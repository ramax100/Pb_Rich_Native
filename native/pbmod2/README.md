# pbmod2 — native file-redirect hook

Membuat 17 fitur cheat berbasis JSON bekerja seperti wallhack.

## Masalah yang diselesaikan

- Wallhack & chams bekerja karena `libpbmod.so` meng-hook OpenGL di proses game `:jogo` — murni runtime, tidak bergantung file.
- 17 fitur lain mem-patch JSON ke `files/cache/`, tapi game (selalu online) men-download ulang asset dari server dan menimpa cache itu, sehingga patch tidak pernah terbaca engine.

## Cara kerja pbmod2

1. `PbSelfPatch.apply()` sekarang juga menyalin 5 JSON yang sudah di-patch ke `files/pbpatch/` (lewat method baru `mirrorToPatchDir`). Direktori ini TIDAK pernah disentuh downloader game.
2. `libpbmod2.so` meng-hook `__openat` (jalur libc yang dipakai `open`/`openat`/`fopen` bionic) lewat GOT/PLT patching di modul engine `libpbnativo.so` — teknik yang sama dengan hook EGL milik pbmod.
3. Saat engine membuka `files/cache/st__static_game_*.json`, hook mengarahkan open ke `files/pbpatch/st__static_game_*.json` (jika file patch ada). Jadi engine selalu membaca versi patch, bukan versi server.

## Kapan hook dipasang

- `App.onCreate()` memuat `libpbmod2` di SEMUA proses (termasuk `:jogo`) via `System.loadLibrary("pbmod2")`. Constructor + JNI_OnLoad langsung memasang hook.
- `JogoActivity.onCreate()` memanggil `pbmod2Rehook()` (native) SETELAH `super.onCreate()` memuat `libpbnativo`, sehingga GOT engine yang baru dimuat ikut ter-hook.

## Build

```sh
NDK=android-ndk-r26d
BIN=$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin
$BIN/aarch64-linux-android34-clang -shared -fPIC -O2 -Wall -o libpbmod2-arm64.so pbmod2.c -llog
$BIN/armv7a-linux-androideabi34-clang -shared -fPIC -O2 -Wall -o libpbmod2-arm.so pbmod2.c -llog
# lalu salin:
#   libpbmod2-arm64.so -> lib/arm64-v8a/libpbmod2.so
#   libpbmod2-arm.so   -> lib/armeabi-v7a/libpbmod2.so
```

## Catatan runtime

- Perubahan fitur berlaku pada pemuatan asset berikutnya (match/respawn baru), bukan seketika di tengah frame.
- Jika suatu fitur masih belum terasa, kemungkinan regex patch di `PbSelfPatch` perlu disesuaikan dengan struktur JSON terbaru dari server — logika hook-nya sendiri sudah benar.
