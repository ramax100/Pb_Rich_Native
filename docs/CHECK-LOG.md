# Cara Memeriksa Log Aplikasi

Jika aplikasi masih mengalami force close setelah patch, Anda bisa memeriksa log untuk mengetahui penyebab crash.

## Method 1: Menggunakan ADB

### Langkah 1: Install aplikasi ke device

```bash
adb install -r Pb_Rich_Native/releases/A1-with-Vanguard-menu-1.0.38-feature-fix-patched.apk
```

### Langkah 2: Buka aplikasi dan biarkan crash (jika terjadi)

### Langkah 3: Ambil log dari device

Log file `menu.log` disimpan di internal storage aplikasi. Untuk mengaksesnya:

```bash
# Copy log file dari device ke komputer
adb shell run-as app.pbmobile.nativo cat files/menu.log > menu.log
```

Atau gunakan pull:

```bash
# Pull file menu.log (mungkin perlu root untuk some devices)
adb pull /data/data/app.pbmobile.nativo/files/menu.log ./menu.log 2>/dev/null || \
adb shell "run-as app.pbmobile.nativo cat files/menu.log" > menu.log
```

### Langkah 4: Baca log

File `menu.log` berisi timestamp dan pesan error. Contoh format:

```
1733835600000 boot patch error java.lang.NullPointerException: ...
1733835601234 pbmod load error java.lang.UnsatisfiedLinkError: ...
1733835602345 dominios init error java.io.FileNotFoundException: ...
1733835603456 firebase init error com.google.firebase.FirebaseException: ...
```

## Method 2: Menggunakan Logcat (untuk exception Java/Kotlin)

Jika crash terjadi di Java layer (bukan native), Anda juga bisa menggunakan logcat:

```bash
# Clear previous logs
adb logcat -c

# Watch logs
adb logcat | grep -E "(PB|App|CheatMenu|Firebase)"
```

## Method 3: Check System Log

```bash
# Get crash info from system log
adb logcat -b crash
```

## Method 4: Check ActivityManager Log

Untuk Android 10+ (API 29+), Anda bisa check exit reason:

```bash
# Get recent process exit reasons
adb shell dumpsys activity services | grep -A 50 "Recent processes"
```

## Expected Log Contents

Jika aplikasi tidak ada masalah, `menu.log` seharusnya kosong atau hanya berisi info normal.

Jika ada error, Anda akan melihat pesan seperti:

1. **Boot patch error**: Masalah saat patching assets (file tidak ditemukan, format salah, dll)
2. **PBMOD load error**: Masalah saat load native library
   - `UnsatisfiedLinkError`: Library tidak kompatibel atau missing dependency
   - `UnsatisfiedLinkError: dlopen failed`: Library tidak bisa di-load oleh system
3. **Dominios init error**: Masalah inisialisasi domain (file tidak ditemukan, JSON parse error, dll)
4. **Firebase init error**: Masalah Firebase initialization

## Jika Log Tidak Tersedia

Jika log tidak bisa diakses, kemungkinan:

1. **Native crash (C/C++)**: Crash terjadi di native layer, bukan Java layer
   - Diperlukan debugging dengan GDB atau LLDB
   - Check tombol `lib/arm64-v8a/libpbmod.so` untuk debug symbols
   
2. **Very early crash**: Crash terjadi sebelum `App.onCreate()` dipanggil
   - Check `MainActivity` untuk masalah di `onCreate()`
   - Check `AndroidManifest.xml` untuk konfigurasi yang salah

3. **Permission issue**: Aplikasi tidak punya permission untuk menulis log
   - Check `AndroidManifest.xml` permissions

## Debugging Native Crash

Jika crash di native layer:

```bash
# Check if native libraries are loaded
adb shell ls -l /data/data/app.pbmobile.nativo/lib/

# Get native stack trace
adb logcat -b native
```

## Tools Required

- ADB (Android Debug Bridge)
- Shell access (bisa root untuk some operations)
- Basic understanding of Android architecture

## Support

Jika masih mengalami masalah setelah memeriksa log:

1. Share isi `menu.log` ke developer
2. Berikan informasi device (model, Android version, arsitektur CPU)
3. Describe langkah-langkah untuk reproduce crash
