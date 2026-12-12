# Pb Rich Native

Modifikasi (mod menu) untuk PB Mobile Native 1.0.38, dengan overlay menu modern
dan sejumlah fitur. Repository ini berisi source hasil decode Apktool beserta
APK rilis yang sudah ditandatangani.

> **Peringatan.** Ini modifikasi untuk game online. Gunakan hanya jika diizinkan
> oleh operator game. Penggunaan mod/cheat pada game online dapat melanggar
> ketentuan layanan dan berisiko banned. Build ini tidak divalidasi pada
> perangkat fisik di lingkungan pembuatannya.

## Fitur Menu

Overlay menu (tombol mengambang) dengan toggle ON/OFF untuk:

| Fitur | Keterangan |
|---|---|
| Wallhack | Melihat musuh menembus dinding |
| Chams | Warna solid mencolok pada model musuh |
| Aimbot | Menarik bidikan ke arah musuh |
| No Recoil | Menghilangkan sentakan senjata |
| No Spread | Menghilangkan penyebaran peluru |
| Infinite Ammo | Peluru/magasin tak terbatas |
| Fast Reload | Reload sangat cepat |
| Anti Smoke | Menghilangkan efek asap |
| Anti Flash | Mengurangi efek flashbang |
| No Switch Delay | Tanpa jeda ganti senjata |
| Auto Fire | Semua senjata jadi otomatis |
| Fire Rate | Menaikkan laju tembak |

Catatan:
- Wallhack, Chams, Aimbot bekerja langsung (sisi klien, native).
- Fitur lain mengubah data senjata/efek; efektif pada senjata yang cocok dan
  aktif setelah masuk match.
- Semua fitur **mati (OFF) setiap kali aplikasi dibuka** — harus diaktifkan ulang.

## Isi Repository

- `AndroidManifest.xml`, `apktool.yml`, `smali/`, `smali_classes2/`, `res/`,
  `lib/`, `assets/` — source hasil decode Apktool.
- `assets/norm/` & `assets/patch/` — aset JSON lokal (XOR 0x5A) yang dibaca
  patcher Java sebelum ditulis ke cache aplikasi.
- `keystore/` — dokumentasi penandatanganan (tanpa file/kredensial keystore).
- `releases/Pb-Rich-Native-v0.1.apk` — APK rilis, ditandatangani v1+v2+v3.
- `docs/` — catatan build & validasi.

## Build & Sign

```sh
# Build dari source
apktool b . -o app-unsigned.apk --frame-path framework

# Align
zipalign -f -p 4 app-unsigned.apk app-aligned.apk

# Sign (wajib v1+v2+v3) — keystore & password lokal, tidak di repo
apksigner sign --ks <keystore-lokal> --ks-key-alias <alias> \
  --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true \
  --out app.apk app-aligned.apk

# Verifikasi
apksigner verify --verbose app.apk
```

Lihat `keystore/README.md` untuk detail penandatanganan.

## Instalasi

1. Uninstall versi lama (signature berbeda tidak bisa update tanpa uninstall).
2. Install `releases/Pb-Rich-Native-v0.1.apk`.
3. Buka aplikasi. Jika diminta izin **"Tampil di atas aplikasi lain"**,
   aktifkan untuk aplikasi ini, lalu buka lagi.
4. Ketuk tombol mengambang untuk membuka menu; aktifkan fitur yang diinginkan.
