# Tugas 8 - Shared Preferences

Aplikasi Flutter sederhana untuk menyimpan nama pengguna di perangkat, menampilkan sapaan setelah aplikasi dibuka kembali, serta mengedit atau menghapus nama.

## SharedPreferences

`shared_preferences` menyediakan penyimpanan lokal berbentuk pasangan kunci-nilai untuk data sederhana. Aplikasi ini menyimpan nama sebagai string dengan kunci `user_name`. Data tersimpan di perangkat dan tetap tersedia setelah aplikasi ditutup atau dimulai ulang. Penyimpanan ini bukan pengganti database untuk data yang kompleks atau kritis.

## Teknologi dan dependensi

- Flutter dan Dart
- Material Design 3
- Package `shared_preferences`
- VS Code dan Android Emulator/perangkat Android

Package sudah dicantumkan di `pubspec.yaml`. Untuk menambahkannya melalui terminal pada proyek Flutter:

```shell
flutter pub add shared_preferences
```

Kemudian ambil dependensi:

```shell
flutter pub get
```

## Struktur folder yang relevan

```text
tugasp9/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── screens/
│   │   └── name_home_page.dart
│   └── widgets/
│       ├── error_banner.dart
│       ├── home_header.dart
│       ├── name_form_card.dart
│       └── welcome_card.dart
├── test/
│   └── widget_test.dart
├── pubspec.yaml
└── README.md
```

## Implementasi

Implementasi aplikasi dipisahkan agar mudah dibaca dan dipelihara:

- [`lib/main.dart`](lib/main.dart) hanya menjalankan aplikasi.
- [`lib/app.dart`](lib/app.dart) mengatur tema Material 3 dan membuka halaman utama.
- [`lib/screens/name_home_page.dart`](lib/screens/name_home_page.dart) mengelola nama, status pemuatan, dan pemanggilan SharedPreferences.
- [`lib/widgets/home_header.dart`](lib/widgets/home_header.dart), [`lib/widgets/name_form_card.dart`](lib/widgets/name_form_card.dart), [`lib/widgets/welcome_card.dart`](lib/widgets/welcome_card.dart), dan [`lib/widgets/error_banner.dart`](lib/widgets/error_banner.dart) memisahkan komponen tampilan.
- `initState()` memanggil `loadName()` untuk membaca nama saat aplikasi dimulai.
- `loadName()` mengambil nilai `user_name` dengan `SharedPreferences.getInstance()` dan `getString()`.
- `saveName()` memvalidasi input, memangkas spasi tepi, lalu menyimpan string memakai `setString()`.
- `deleteName()` menghapus nilai dengan `remove()` dan mengembalikan tampilan ke form.
- `TextEditingController` mengisi form saat edit dan dilepas melalui `dispose()`.
- Perubahan tampilan dilakukan melalui `setState()`. Kegagalan operasi ditampilkan kepada pengguna.

Tes widget di [`test/widget_test.dart`](test/widget_test.dart) mencakup validasi nama kosong, simpan, edit, pemuatan ulang aplikasi, dan hapus.

## Menjalankan aplikasi di VS Code

1. Buka folder proyek `tugasp9` di VS Code.
2. Pastikan ekstensi Flutter dan Dart terpasang, lalu jalankan `Flutter: Select Device` untuk memilih emulator/perangkat Android.
3. Jalankan `flutter pub get` di terminal terintegrasi.
4. Tekan `F5`, atau jalankan `flutter run` dari terminal.

## Menguji penyimpanan setelah aplikasi ditutup

1. Jalankan aplikasi dan masukkan nama, misalnya `Andi`, lalu tekan **Simpan Nama**.
2. Pastikan halaman menampilkan **Selamat Datang, Andi!**
3. Hentikan aplikasi sepenuhnya melalui emulator (bukan hot reload), lalu jalankan kembali.
4. Nama `Andi` seharusnya dimuat dan sapaan kembali terlihat.
5. Gunakan **Edit Nama** untuk mengganti nama, atau **Hapus Nama / Logout** untuk menghapusnya dan kembali ke form.

Untuk menjalankan tes widget:

```shell
flutter test
```

## Contoh tampilan

- **Pertama kali:** kartu berisi pertanyaan “Siapa nama Anda?”, kolom “Masukkan Nama Anda”, dan tombol **Simpan Nama**.
- **Setelah disimpan:** kartu sapaan **Selamat Datang, Andi!**, tombol **Edit Nama**, dan **Hapus Nama / Logout**.
- **Saat edit:** form terisi nama yang tersimpan dan menyediakan tombol simpan serta batal.
