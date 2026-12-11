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
