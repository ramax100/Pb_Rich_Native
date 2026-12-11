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
- `releases/A1-with-Vanguard-menu-1.0.38-feature-fix.apk`: initial aligned and signed release artifact.
- `releases/A1-with-Vanguard-menu-1.0.38-feature-fix-scroll.apk`: superseded scroll release.
- `releases/A1-with-Vanguard-menu-1.0.38-feature-fix-scroll-fixed.apk`: superseded verifier-fix release.
- `releases/A1-with-Vanguard-menu-1.0.38-feature-fix-menu-visible.apk`: current release; keeps the child panel visible and toggles the outer ScrollView.

## Build and validation

Build with Apktool 2.9.3, then align and sign with Android Build Tools:

```sh
apktool b . -o feature-fix-unsigned.apk
zipalign -f -p 4 feature-fix-unsigned.apk feature-fix-aligned.apk
apksigner sign --ks <local-keystore> --out feature-fix.apk feature-fix-aligned.apk
```

The checked-in release was validated with `unzip -t`, `zipalign -c`, and
`apksigner verify` for v1, v2, and v3 signatures.

Initial release SHA-256:

```text
65eda9b2dd6bbe6d89b51b2b8b585b8a14189950ad164c3c76fce9709601b5f9
```

Superseded scroll release SHA-256:

```text
d9a658c821309d637bba5cc84b03d6c24cdc5785eca39089487939af99430ab8
```

Superseded corrected scroll release SHA-256:

```text
7546369b1f369b41bdf85805088aa300bdcd0de20d38beb6dc8f754918719def
```

Current menu-visible release SHA-256:

```text
04e14706a05da6b2470b70676c696abaf5703b4072e8313a17f7fef9285e6247
```

Runtime device/logcat testing is still required. The previously confirmed
working feature was wallhack; the remaining feature toggles are not claimed
as runtime-proven by this repository.
