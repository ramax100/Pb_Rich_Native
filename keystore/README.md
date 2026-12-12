# Keystore

Keystore digunakan untuk menandatangani APK Pb Rich Native.

## Keamanan

> File keystore (`*.keystore`, `*.jks`) dan kredensialnya **TIDAK** disimpan di
> repository ini. Lihat `.gitignore` — semua material penandatanganan diblokir.
>
> Password, alias, dan file keystore disimpan **secara lokal** oleh pemilik repo
> dan tidak boleh dibagikan di repository publik.

## Cara Build & Sign

```sh
# 1. Build dari source
apktool b . -o app-unsigned.apk --frame-path framework

# 2. Align
zipalign -f -p 4 app-unsigned.apk app-aligned.apk

# 3. Sign dengan apksigner (WAJIB v1+v2+v3)
apksigner sign \
  --ks <path-ke-keystore-lokal-anda> \
  --ks-key-alias <alias-anda> \
  --v1-signing-enabled true \
  --v2-signing-enabled true \
  --v3-signing-enabled true \
  --out app.apk app-aligned.apk

# 4. Verifikasi
apksigner verify --verbose app.apk
```

Password/alias akan diminta interaktif oleh `apksigner`, atau gunakan
`--ks-pass`/`--key-pass` dari sumber yang aman (variabel lingkungan / file di
luar repo). **Jangan** tuliskan password di dalam file yang di-commit.

## Catatan tentang Signature

- Android 11+ (API 30+) mewajibkan signature **v2 atau lebih tinggi**.
- `jarsigner` hanya menghasilkan v1 → APK ditolak "paket tidak valid".
- Selalu gunakan `apksigner` dengan v2+v3 aktif.
- APK yang di-sign dengan keystore berbeda dari rilis lama tidak bisa update
  tanpa uninstall dulu. Uninstall sekali, lalu install APK baru.
