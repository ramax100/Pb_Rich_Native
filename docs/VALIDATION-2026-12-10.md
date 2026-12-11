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
