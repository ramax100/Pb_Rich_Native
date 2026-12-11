// pbmod2 — native file-redirect hook for PB Mobile cheat JSON assets.
//
// Why this exists:
//   Wallhack/chams work because libpbmod.so hooks OpenGL inside the :jogo
//   game process. The other 17 cheat features rely on PbSelfPatch rewriting
//   JSON into files/cache/, but the running game re-downloads the server
//   asset over that cache, so the JSON edits never take effect.
//
//   pbmod2 fixes that by hooking the libc file-open path that the native
//   engine (libpbnativo.so) uses to read its asset JSON. When the engine
//   opens one of the patched asset files, we transparently redirect the
//   open to our own patched copy kept in files/pbpatch/, which the game's
//   downloader never touches. This mirrors how wallhack is applied purely
//   at runtime, so toggles take effect regardless of the server cache.
//
// Mechanism: GOT/PLT hook of __openat (the libc entry that open/openat and
// the fopen family funnel through) in every loaded module, same style the
// existing pbmod uses for eglGetProcAddress.

#include <android/log.h>
#include <jni.h>
#include <dlfcn.h>
#include <elf.h>
#include <fcntl.h>
#include <link.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

#define LOG_TAG "pbmod2"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, __VA_ARGS__)

// Absolute app data dir. Package is app.pbmobile.nativo (see manifest).
#define APP_FILES "/data/data/app.pbmobile.nativo/files"
#define PATCH_DIR APP_FILES "/pbpatch"

// The five asset basenames PbSelfPatch produces. The engine opens them from
// files/cache/<name>; we redirect to files/pbpatch/<name> when present.
static const char *kAssetNames[] = {
    "st__static_game_weapons.json",
    "st__static_game_charas.json",
    "st__static_game_recoil_extra.json",
    "st__static_game_fx_effects.json",
    "st__static_game_weapon_anims.json",
};
static const int kAssetCount = (int)(sizeof(kAssetNames) / sizeof(kAssetNames[0]));

typedef int (*openat_fn)(int, const char *, int, ...);
static openat_fn g_real_openat = NULL;

// Return the patched replacement path for a given open path, or NULL if the
// path is not one of our asset files or no patched copy exists.
static const char *redirect_path(const char *path, char *buf, size_t buflen) {
    if (!path) return NULL;
    // Only interested in the engine's asset cache reads.
    if (!strstr(path, "st__static_game_")) return NULL;

    // Diagnostic: record every asset-looking open so logcat shows the exact
    // paths the engine uses, even when no patched copy exists yet.
    LOGI("asset open seen: %s", path);

    const char *base = strrchr(path, '/');
    base = base ? base + 1 : path;

    for (int i = 0; i < kAssetCount; i++) {
        if (strcmp(base, kAssetNames[i]) == 0) {
            snprintf(buf, buflen, "%s/%s", PATCH_DIR, kAssetNames[i]);
            // Only redirect if our patched copy actually exists.
            if (access(buf, R_OK) == 0) {
                return buf;
            }
            return NULL;
        }
    }
    return NULL;
}

typedef int (*open_fn)(const char *, int, ...);
static open_fn g_real_open = NULL;

// Pick the path to actually open: the patched copy if this is one of our
// asset reads, otherwise the original.
static const char *pick_path(const char *path, int flags, char *buf, size_t n) {
    if ((flags & O_ACCMODE) == O_RDONLY && !(flags & O_CREAT)) {
        const char *rp = redirect_path(path, buf, n);
        if (rp) {
            LOGI("redirect %s -> %s", path, rp);
            return rp;
        }
    }
    return path;
}

// Replacement for open(2) — this is the symbol libpbnativo.so imports.
static int my_open(const char *path, int flags, ...) {
    mode_t mode = 0;
    if (flags & O_CREAT) {
        va_list ap;
        va_start(ap, flags);
        mode = (mode_t)va_arg(ap, int);
        va_end(ap);
    }
    char buf[512];
    const char *p = pick_path(path, flags, buf, sizeof(buf));
    if (!g_real_open) {
        g_real_open = (open_fn)dlsym(RTLD_NEXT, "open");
    }
    if (flags & O_CREAT) return g_real_open(p, flags, mode);
    return g_real_open(p, flags);
}

// Replacement for openat(2) / __openat. Variadic mode arg is forwarded.
static int my_openat(int dirfd, const char *path, int flags, ...) {
    mode_t mode = 0;
    if (flags & O_CREAT) {
        va_list ap;
        va_start(ap, flags);
        mode = (mode_t)va_arg(ap, int);
        va_end(ap);
    }
    char buf[512];
    const char *p = pick_path(path, flags, buf, sizeof(buf));
    if (!g_real_openat) {
        g_real_openat = (openat_fn)dlsym(RTLD_NEXT, "openat");
    }
    if (flags & O_CREAT) return g_real_openat(dirfd, p, flags, mode);
    return g_real_openat(dirfd, p, flags);
}

// --- GOT hooking helpers -------------------------------------------------

static int patch_got_for_symbol(struct dl_phdr_info *info, const char *want,
                                void *replacement, void **out_orig) {
    const ElfW(Dyn) *dyn = NULL;
    ElfW(Addr) base = info->dlpi_addr;

    for (int i = 0; i < info->dlpi_phnum; i++) {
        if (info->dlpi_phdr[i].p_type == PT_DYNAMIC) {
            dyn = (const ElfW(Dyn) *)(base + info->dlpi_phdr[i].p_vaddr);
            break;
        }
    }
    if (!dyn) return 0;

    const char *strtab = NULL;
    const ElfW(Sym) *symtab = NULL;
    ElfW(Addr) jmprel = 0, rela = 0;
    size_t pltrelsz = 0, relasz = 0;
    // On arm64 the dynamic relocations are RELA; on 32-bit arm they are REL.
    // We only ever read r_offset and r_info, which share the same layout in
    // both; the stride is the only thing that differs.
#if defined(__LP64__)
    size_t relent = sizeof(ElfW(Rela));
#else
    size_t relent = sizeof(ElfW(Rel));
#endif

    for (; dyn->d_tag != DT_NULL; dyn++) {
        switch (dyn->d_tag) {
            case DT_STRTAB: strtab = (const char *)(dyn->d_un.d_ptr); break;
            case DT_SYMTAB: symtab = (const ElfW(Sym) *)(dyn->d_un.d_ptr); break;
            case DT_JMPREL: jmprel = dyn->d_un.d_ptr; break;
            case DT_PLTRELSZ: pltrelsz = dyn->d_un.d_val; break;
#if defined(__LP64__)
            case DT_RELA: rela = dyn->d_un.d_ptr; break;
            case DT_RELASZ: relasz = dyn->d_un.d_val; break;
            case DT_RELAENT: relent = dyn->d_un.d_val; break;
#else
            case DT_REL: rela = dyn->d_un.d_ptr; break;
            case DT_RELSZ: relasz = dyn->d_un.d_val; break;
            case DT_RELENT: relent = dyn->d_un.d_val; break;
#endif
        }
    }
    if (!strtab || !symtab) return 0;

    // Some linkers store already-relocated absolute pointers, others store
    // offsets relative to the load base. Normalize both.
    if ((ElfW(Addr))strtab < base) strtab = (const char *)(base + (ElfW(Addr))strtab);
    if ((ElfW(Addr))symtab < base) symtab = (const ElfW(Sym) *)(base + (ElfW(Addr))symtab);

    int patched = 0;
    size_t pagesz = (size_t)sysconf(_SC_PAGESIZE);

    // Walk both the PLT relocations (JMPREL) and the general reloc table; the
    // target symbol may live in either depending on how the module was built.
    for (int pass = 0; pass < 2; pass++) {
        ElfW(Addr) tbl = pass == 0 ? jmprel : rela;
        size_t sz = pass == 0 ? pltrelsz : relasz;
        if (!tbl || !sz) continue;
        if ((ElfW(Addr))tbl < base) tbl = base + tbl;

        size_t count = sz / relent;
        for (size_t i = 0; i < count; i++) {
            // r_offset and r_info are the leading fields of both Rel and Rela.
            const ElfW(Rel) *r = (const ElfW(Rel) *)(tbl + i * relent);
#if defined(__LP64__)
            uint32_t symidx = (uint32_t)ELF64_R_SYM(r->r_info);
#else
            uint32_t symidx = (uint32_t)ELF32_R_SYM(r->r_info);
#endif
            if (symidx == 0) continue;
            const char *name = strtab + symtab[symidx].st_name;
            if (strcmp(name, want) != 0) continue;

            void **slot = (void **)(base + r->r_offset);
            if (out_orig && *out_orig == NULL) *out_orig = *slot;

            // Make the GOT page writable, patch, restore protection.
            void *page = (void *)((uintptr_t)slot & ~(pagesz - 1));
            if (mprotect(page, pagesz, PROT_READ | PROT_WRITE) == 0) {
                *slot = replacement;
                mprotect(page, pagesz, PROT_READ);
                __builtin___clear_cache((char *)slot, (char *)slot + sizeof(void *));
                patched++;
            }
        }
    }
    return patched;
}

struct hook_ctx {
    int total;
};

static int phdr_cb(struct dl_phdr_info *info, size_t size, void *data) {
    (void)size;
    struct hook_ctx *ctx = (struct hook_ctx *)data;
    const char *name = info->dlpi_name ? info->dlpi_name : "";

    // Hook the game engine and any module that resolves asset opens. We skip
    // our own libs and the linker to avoid self-recursion surprises.
    if (strstr(name, "pbmod")) return 0;

    int n = 0;
    // libpbnativo.so imports plain open(); other readers may use openat or the
    // bionic-internal __openat. Hook whichever GOT slots exist.
    n += patch_got_for_symbol(info, "open", (void *)my_open, NULL);
    n += patch_got_for_symbol(info, "openat", (void *)my_openat, NULL);
    n += patch_got_for_symbol(info, "__openat", (void *)my_openat, NULL);

    if (n > 0) {
        LOGI("hooked open-family in %s (%d slot%s)", name[0] ? name : "(main)", n,
             n == 1 ? "" : "s");
        ctx->total += n;
    }
    return 0;
}

static void install_hooks(void) {
    // Resolve the real libc entries up front so the wrappers can forward.
    if (!g_real_open) g_real_open = (open_fn)dlsym(RTLD_DEFAULT, "open");
    if (!g_real_openat) g_real_openat = (openat_fn)dlsym(RTLD_DEFAULT, "openat");
    struct hook_ctx ctx = {0};
    dl_iterate_phdr(phdr_cb, &ctx);
    LOGI("pbmod2 install done, %d GOT slot(s) patched", ctx.total);
}

__attribute__((constructor)) static void pbmod2_init(void) {
    LOGI("pbmod2 loading");
    install_hooks();
}

// Exposed so Java can re-run the hook after later dlopen()s if needed.
__attribute__((visibility("default"))) void pbmod2_rehook(void) {
    install_hooks();
}

// JNI binding for: static native void pbmod2Rehook();
// declared in app.pbmobile.nativo.JogoActivity. Called from JogoActivity
// .onCreate() after NativeActivity has loaded libpbnativo, so the hook lands
// on the engine's GOT.
JNIEXPORT void JNICALL
Java_app_pbmobile_nativo_JogoActivity_pbmod2Rehook(JNIEnv *env, jclass clazz) {
    (void)env;
    (void)clazz;
    install_hooks();
}

JNIEXPORT jint JNI_OnLoad(JavaVM *vm, void *reserved) {
    (void)vm;
    (void)reserved;
    install_hooks();
    return JNI_VERSION_1_6;
}
