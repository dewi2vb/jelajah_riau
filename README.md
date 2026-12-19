# Jelajah Riau (mengikuti Jobsheet P8-P12)

## Fitur saat ini

- Jelajahi 12 kabupaten/kota, detail wilayah, kecamatan, destinasi, dan peta.
- Simpan wilayah favorit di perangkat, buka petunjuk arah, atau bagikan informasi destinasi.
- Informasi teks wilayah dan favorit tersedia offline; foto, peta, dan cuaca memerlukan internet.
- Sumber foto dapat dibuka dari layar autentikasi dan detail wilayah.

## Catatan sebelum produksi

- Login dan pendaftaran masih demo; akun baru tidak tersimpan setelah aplikasi ditutup.
- Nomor telepon pada detail wilayah adalah nomor contoh, bukan kontak resmi.
- Cuaca memakai `OWM_API_KEY`. Nilai yang dimasukkan ke aplikasi Flutter akan tertanam di build, jadi gunakan hanya untuk pengujian dan pindahkan request melalui backend sebelum rilis.
- Pastikan data wilayah, kontak, dan atribusi foto diverifikasi sebelum dipublikasikan.

1. `flutter create jelajah_riau`, lalu salin isi folder ini (timpa `lib/`), hapus `test/widget_test.dart`.
2. `flutter pub add sqflite path provider shared_preferences url_launcher http flutter_map latlong2`
3. Tambahkan isi `gitignore-tambahan.txt` ke `.gitignore`.
4. Salin `env.example.json` menjadi `env.json`, isi API key.
5. Di `android/app/src/main/AndroidManifest.xml`, sebelum `<application>`:

        <uses-permission android:name="android.permission.INTERNET"/>
        <queries>
          <intent>
            <action android:name="android.intent.action.VIEW"/>
            <data android:scheme="https"/>
          </intent>
          <intent>
            <action android:name="android.intent.action.DIAL"/>
            <data android:scheme="tel"/>
          </intent>
        </queries>

   `<queries>` diperlukan Android 11+ agar aplikasi boleh mencari browser dan aplikasi telepon. Jika file sudah punya `<queries>`, gabungkan. CALL_PHONE tidak diperlukan.
6. `flutter analyze`, `flutter test`, `flutter run --dart-define-from-file=env.json`
7. Untuk APK Android dengan cuaca aktif: `flutter build apk --debug --dart-define-from-file=env.json`

Catatan: API key tetap ikut tertanam di APK, jadi cara ini hanya menjaga key agar tidak masuk Git.
