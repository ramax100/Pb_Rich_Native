# Pb Rich Native — A1 Vanguard feature-fix

Source-level Android project and signed APK for the A1/Vanguard 1.0.38
feature-fix build.

> This repository contains modifications for an online game. Use only where
> permitted by the game operator. The build has not been validated on a
> physical Android device in this environment.

## Contents

- `AndroidManifest.xml`, `apktool.yml`, `smali/`, `smali_classes2/`, `res/`,
  `lib/`, and `assets/`: Apktool-decoded source used for the build.
- `assets/norm/` and `assets/patch/`: XOR-encoded local JSON assets consumed
  by the Java patcher; the patcher decodes them with key `0x5a` before writing
  the app cache.
- `releases/`: Signed APK releases.
  - `A1-with-Vanguard-menu-1.0.38-feature-fix.apk`: initial aligned and signed release artifact.
  - `A1-with-Vanguard-menu-1.0.38-feature-fix-scroll.apk`: superseded scroll release.
  - `A1-with-Vanguard-menu-1.0.38-feature-fix-scroll-fixed.apk`: superseded verifier-fix release.
  - `A1-with-Vanguard-menu-1.0.38-feature-fix-menu-visible.apk`: superseded menu visibility fix release.
  - `A1-with-Vanguard-menu-1.0.38-feature-fix-patched.apk`: **force close fix release** - comprehensive exception handling.
- `docs/`: Documentation.
  - `VALIDATION-2026-12-10.md`: Build and validation results.
  - `FIX-FORCE-CLOSE-2026-12-11.md`: Details of the force close fix.
  - `CHECK-LOG.md`: How to check application logs.
  - `README-PATCH.md`: Patch notes and usage guide.

## Build and validation

Build with Apktool 2.9.3, then align and sign with Android Build Tools:

```sh
apktool b . -o feature-fix-unsigned.apk
zipalign -f -p 4 feature-fix-unsigned.apk feature-fix-aligned.apk
apksigner sign --ks <local-keystore> --out feature-fix.apk feature-fix-aligned.apk
```

The checked-in release was validated with `unzip -t`, `zipalign -c`, and
`apksigner verify` for v1, v2, and v3 signatures.

### Force Close Fix (2026-12-11)

This patch adds comprehensive exception handling in `App.onCreate()` to prevent
application crash on startup. Each operation has its own try-catch block with
logging to `menu.log`.

**SHA-256**: `179ddf859be78c7c7182a66d1db85cf2b17e253ab33f2f209ac2f7933176f70f`

If the app still crashes after this patch:

1. Check `menu.log` in app's internal storage
2. The log will show which operation failed and why
3. For native crashes, use `adb logcat -b native` or GDB/LLDB

See `docs/FIX-FORCE-CLOSE-2026-12-11.md` and `docs/CHECK-LOG.md` for details.

## Runtime device/logcat testing

Runtime device testing is required to verify the feature behavior. The
previously confirmed working feature was wallhack; the remaining feature
toggles are not claimed as runtime-proven by this repository.

For the force close fix, runtime testing should verify:

- App starts without crashing
- Error logs are written to `menu.log` if any step fails
- Menu features are available in the overlay
