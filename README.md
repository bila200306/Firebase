Latihan Firebase

Project percobaan implementasi Firebase pada aplikasi Flutter dengan menggunakan Firebase Authentication dan Firebase Cloud Messaging (FCM).

Project ini dibuat untuk mempelajari proses autentikasi pengguna serta pengiriman push notification melalui Postman dan Backend PHP menggunakan Firebase Cloud Messaging HTTP v1 API.

Identitas Mahasiswa

Keterangan

Data

Nama

Nabila Innas

NIM

1124160217


Program Studi

Software Engineering

Fitur Aplikasi

Autentikasi pengguna menggunakan Firebase Authentication.

Menampilkan informasi pengguna setelah login.

Menampilkan foto profil pengguna.

Memantau status autentikasi pengguna.

Mendapatkan FCM Token dari perangkat.

Menerima push notification dari Firebase Cloud Messaging.

Menangani notifikasi ketika aplikasi berada di foreground dan background.

Pengiriman notifikasi menggunakan Postman.

Pengiriman notifikasi menggunakan Backend PHP.

Teknologi yang Digunakan

Flutter

Dart

Firebase Authentication

Firebase Cloud Messaging (FCM)

Firebase HTTP v1 API

Postman

PHP 8.3

cURL

OpenSSL

Alur Pengiriman Notifikasi

Pengguna melakukan login pada aplikasi Flutter.

Aplikasi terhubung dengan Firebase.

Aplikasi mendapatkan FCM Token dari perangkat.

FCM Token digunakan sebagai tujuan pengiriman notifikasi.

Pengiriman notifikasi dilakukan melalui Postman atau Backend PHP.

Request diteruskan ke Firebase Cloud Messaging HTTP v1 API.

Firebase memproses dan mengirimkan notifikasi ke perangkat.

Notifikasi diterima dan ditampilkan pada perangkat Android.

Hasil Pengujian

1. Pengiriman Notifikasi Menggunakan Postman
1. Firebase Authentication

Pengujian dilakukan untuk memastikan proses autentikasi pengguna berhasil terhubung dengan Firebase Authentication.

Tampilan halaman aplikasi:



2. Informasi Profil Pengguna

Aplikasi menampilkan informasi pengguna yang berhasil melakukan autentikasi, termasuk nama dan foto profil.

Tampilan profil pengguna:



3. Pengiriman Notifikasi Menggunakan Postman

Pengujian pengiriman push notification dilakukan menggunakan Postman melalui Firebase Cloud Messaging HTTP v1 API.

Request pengiriman notifikasi:
![Request Postman](screenshot/token.png)
![Request Postman](screenshot/topic.png)


Hasil notifikasi pada aplikasi:
![Request Postman](screenshot/one_devices.png)
![Request Postman](screenshot/all_devices.png)


4. Pengiriman Notifikasi Menggunakan Backend PHP

Pengiriman notifikasi dilakukan melalui halaman Backend PHP yang terintegrasi dengan Firebase Cloud Messaging HTTP v1 API.

Backend PHP menggunakan Service Account untuk mendapatkan akses autentikasi sebelum mengirimkan request ke Firebase.

Tampilan Backend PHP:

![Request Postman](screenshot/backend_token.png)
![Request Postman](screenshot/backend_all.png)


Hasil notifikasi pada aplikasi:
![Request Postman](screenshot/notif_backend.png)


5. Notifikasi pada Notification Panel

Notifikasi yang dikirim melalui Postman dan Backend PHP ditampilkan pada notification panel perangkat Android.

Tampilan notification panel:
![Request Postman](screenshot/all.png)

Cara Menjalankan Project

Pastikan perangkat sudah memiliki Flutter SDK dan konfigurasi Firebase yang sesuai.

1. Install Dependencies

Jalankan perintah berikut pada terminal:

flutter pub get

2. Menjalankan Aplikasi Flutter

flutter run

3. Menjalankan Backend PHP

Masuk ke folder PHP:

cd php

Jalankan server lokal:

php -S localhost:8000

Buka browser dan akses:

http://localhost:8000

4. Konfigurasi Backend PHP

Pastikan file service-account.json sudah tersedia di folder PHP dan konfigurasi SSL sudah diatur pada php.ini.

Catatan: File service-account.json berisi kredensial sensitif dan tidak boleh diunggah ke repository GitHub.

Struktur Folder

latihan_firebase/
│
├── android/
├── assets/
├── lib/
│   ├── screens/
│   │   └── screenshot/
│   ├── main.dart
│   └── firebase_options.dart
│
├── php/
│   ├── index.php
│   └── cacert.pem
│
├── pubspec.yaml
├── .gitignore
└── README.md

Kesimpulan

Berdasarkan hasil pengujian, Firebase Authentication dan Firebase Cloud Messaging berhasil diimplementasikan pada aplikasi Flutter.

Proses autentikasi pengguna dapat dilakukan menggunakan Firebase Authentication, sedangkan pengiriman push notification dapat dilakukan melalui Postman maupun Backend PHP menggunakan Firebase Cloud Messaging HTTP v1 API.

Notifikasi berhasil dikirim dan diterima oleh perangkat Android menggunakan FCM Token yang diperoleh dari aplikasi.

Project: Latihan Firebase
Framework: Flutter
Backend: PHP
Notification Service: Firebase Cloud Messaging