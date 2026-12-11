# Validation — 2026-12-10

- Apktool build: passed.
- ZIP integrity: passed.
- Zip alignment: passed.
- APK Signature Scheme v1/v2/v3: passed.
- Ten XOR-decoded asset JSON files parsed successfully.
- `libpbnativo.so` was preserved from the native host.
- No `adb`, emulator, or physical-device runtime test was available.

The source applies `cheat.cfg` and local cache preparation from the launcher
process, guards the `:jogo` process, and schedules re-application after Settings
changes. Native runtime consumption of every local asset still needs device
verification.


## Scroll/menu fix

The updated APK `A1-with-Vanguard-menu-1.0.38-feature-fix-scroll.apk` adds all
18 configured menu entries. The overlay panel is now a 240dp by 420dp
`ScrollView`, and the drag/tap listener toggles the scroll container rather
than hiding only its child layout.

Updated APK SHA-256: `d9a658c821309d637bba5cc84b03d6c24cdc5785eca39089487939af99430ab8`.


## Runtime verifier fix

The first scroll build reused the Dalvik register holding the `ScrollView` as a
`WindowManager.LayoutParams` integer before constructing `MenuService$2`. That
can cause a verifier failure when the overlay service starts. The corrected APK
constructs the listener before that register is reused.

Corrected APK: `A1-with-Vanguard-menu-1.0.38-feature-fix-scroll-fixed.apk`

Corrected APK SHA-256: `7546369b1f369b41bdf85805088aa300bdcd0de20d38beb6dc8f754918719def`.


## Menu visibility fix

The verifier-fixed build still hid the inner LinearLayout while toggling only
the outer ScrollView. The current build removes that child `GONE` state: the
outer ScrollView starts hidden, and tapping PB makes both the container and its
18-feature panel visible.

Current APK: `A1-with-Vanguard-menu-1.0.38-feature-fix-menu-visible.apk`

Current APK SHA-256: `04e14706a05da6b2470b70676c696abaf5703b4072e8313a17f7fef9285e6247`.


## Force close fix — 2026-12-11

Aplikasi mengalami force close saat dibuka karena exception yang tidak tertangkap
di `App.onCreate()`. Patch ini menambahkan comprehensive exception handling di
setiap step dari `onCreate()` untuk mencegah crash.

- Added try-catch untuk `super.onCreate()`
- Added try-catch untuk `CheatMenu.writeCfg()` dan `PbSelfPatch.apply()`
- Added try-catch untuk `System.loadLibrary("pbmod")` (catch `UnsatisfiedLinkError` dan `Exception`)
- Added try-catch untuk `Dominios.init()`
- Added try-catch untuk `FirebaseApp.initializeApp()`

Setiap exception dicatat ke log file `menu.log` untuk debugging lebih lanjut.

Patched APK: `A1-with-Vanguard-menu-1.0.38-feature-fix-patched.apk`

Patched APK SHA-256: `179ddf859be78c7c7182a66d1db85cf2b17e253ab33f2f209ac2f7933176f70f`

Dokumentasi lengkap:
- `docs/FIX-FORCE-CLOSE-2026-12-11.md` - Details of the fix
- `docs/CHECK-LOG.md` - How to check logs
- `docs/README-PATCH.md` - Patch notes and usage guide
