# Keystore PB-RICH

Keystore untuk menandatangani APK Pb Rich Native.

## Detail

- File: `pb-rich.keystore`
- Alias: `pbrich`
- Store password: `pbrich123`
- Key password: `pbrich123`
- Certificate: `CN=Cheat Pb Rich, OU=Local Build, O=Local Build, L=Unknown, ST=Riau, C=ID`
- Algoritma: SHA256withRSA, RSA 2048-bit

## PENTING

Keystore ini dibuat ulang pada 2026-12-11 karena keystore asli hilang.
Private key BERBEDA dari APK rilis lama (signature PB-RICH-), jadi:

- APK yang di-sign dengan keystore ini TIDAK bisa meng-update APK lama tanpa uninstall.
- Uninstall aplikasi lama SEKALI, lalu install APK baru.
- Setelah itu, semua update berikutnya dengan keystore ini akan cocok tanpa uninstall.

JANGAN hapus file ini. Simpan di repo agar build berikutnya konsisten.

## Cara Build & Sign

```sh
# 1. Build dari source
java -jar apktool.jar b Pb_Rich_Native -o pb-unsigned.apk --frame-path framework

# 2. Sign dengan apksigner (WAJIB v1+v2+v3, bukan jarsigner yang hanya v1)
apksigner sign \
  --ks Pb_Rich_Native/keystore/pb-rich.keystore \
  --ks-pass pass:pbrich123 \
  --key-pass pass:pbrich123 \
  --v1-signing-enabled true \
  --v2-signing-enabled true \
  --v3-signing-enabled true \
  pb-unsigned.apk

# 3. Verifikasi
apksigner verify --verbose pb-unsigned.apk
```

## CATATAN KRITIS tentang Signature

Android 11+ (API 30+) MEWAJIBKAN signature v2 atau lebih tinggi.
`jarsigner` HANYA menghasilkan v1 (JAR signing) -> APK ditolak "paket tidak valid".
SELALU gunakan `apksigner` dengan v2+v3 aktif.
