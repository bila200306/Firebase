
# Latihan Firebase

Project percobaan implementasi Firebase pada aplikasi Flutter dengan menggunakan Firebase Authentication dan Firebase Cloud Messaging (FCM).

Project ini dibuat untuk mempelajari proses autentikasi pengguna serta pengiriman push notification melalui Postman dan Backend PHP menggunakan Firebase Cloud Messaging HTTP v1 API.

## Identitas Mahasiswa

| Keterangan | Data |
|---|---|
| Nama | Nabila Innas |
| NIM | 1124160217 |
| Program Studi | Software Engineering |

## Fitur Aplikasi

- Autentikasi pengguna menggunakan Firebase Authentication.
- Menampilkan informasi pengguna setelah login.
- Menampilkan foto profil pengguna.
- Memantau status autentikasi pengguna.
- Mendapatkan FCM Token dari perangkat.
- Menerima push notification dari Firebase Cloud Messaging.
- Menangani notifikasi ketika aplikasi berada di foreground dan background.
- Pengiriman notifikasi menggunakan Postman.
- Pengiriman notifikasi menggunakan Backend PHP.

## Teknologi yang Digunakan

- Flutter
- Dart
- Firebase Authentication
- Firebase Cloud Messaging (FCM)
- Firebase HTTP v1 API
- Postman
- PHP 8.3
- cURL
- OpenSSL

## Alur Pengiriman Notifikasi

1. Pengguna melakukan login pada aplikasi Flutter.
2. Aplikasi terhubung dengan Firebase.
3. Aplikasi mendapatkan FCM Token dari perangkat.
4. FCM Token digunakan sebagai tujuan pengiriman notifikasi.
5. Pengiriman notifikasi dilakukan melalui Postman atau Backend PHP.
6. Request diteruskan ke Firebase Cloud Messaging HTTP v1 API.
7. Firebase memproses dan mengirimkan notifikasi ke perangkat.
8. Notifikasi diterima dan ditampilkan pada perangkat Android.

## Hasil Pengujian

### 1. Firebase Authentication

Pengujian dilakukan untuk memastikan proses autentikasi pengguna berhasil terhubung dengan Firebase Authentication.

Tampilan halaman aplikasi:

### 2. Informasi Profil Pengguna

Aplikasi menampilkan informasi pengguna yang berhasil melakukan autentikasi, termasuk nama dan foto profil.

Tampilan profil pengguna:

### 3. Pengiriman Notifikasi Menggunakan Postman

Pengujian pengiriman push notification dilakukan menggunakan Postman melalui Firebase Cloud Messaging HTTP v1 API.

Request pengiriman notifikasi:

![Request Postman](screenshots/token.png)

![Request Postman](screenshots/topic.png)

Hasil notifikasi pada aplikasi:

![Notifikasi perangkat](screenshots/one_devices.png)

![Notifikasi seluruh perangkat](screenshots/all_devices.png)

### 4. Pengiriman Notifikasi Menggunakan Backend PHP

Pengiriman notifikasi dilakukan melalui halaman Backend PHP yang terintegrasi dengan Firebase Cloud Messaging HTTP v1 API.

Backend PHP menggunakan Service Account untuk mendapatkan akses autentikasi sebelum mengirimkan request ke Firebase.

Tampilan Backend PHP:

![Backend PHP](screenshots/backend_token.png)

![Backend PHP](screenshots/backend_all.png)

Hasil notifikasi pada aplikasi:

![Notifikasi Backend](screenshots/notif_backend.png)

### 5. Notifikasi pada Notification Panel

Notifikasi yang dikirim melalui Postman dan Backend PHP ditampilkan pada notification panel perangkat Android.

Tampilan notification panel:

![Notification Panel](screenshots/all.png)

## Cara Menjalankan Project

Pastikan perangkat sudah memiliki Flutter SDK dan konfigurasi Firebase yang sesuai.

### 1. Install Dependencies

Jalankan perintah berikut pada terminal:

```bash
flutter pub get
```

### 2. Menjalankan Aplikasi Flutter

```bash
flutter run
```

### 3. Menjalankan Backend PHP

Masuk ke folder PHP:

```bash
cd php
```

Jalankan server lokal:

```bash
php -S localhost:8000
```

Buka browser dan akses:

```text
http://localhost:8000
```

### 4. Konfigurasi Backend PHP

Pastikan file `service-account.json` sudah tersedia di folder PHP dan konfigurasi SSL sudah diatur pada `php.ini`.

Catatan: File `service-account.json` berisi kredensial sensitif dan tidak boleh diunggah ke repository GitHub.

## Struktur Folder

```text
latihan_firebase/
├── android/
├── assets/
├── lib/
│   ├── screens/
│   │   └── screenshots/
│   ├── main.dart
│   └── firebase_options.dart
├── php/
│   ├── index.php
│   ├── .gitignore
│   └── cacert.pem
├── pubspec.yaml
├── .gitignore
└── README.md
```

## Kesimpulan

Berdasarkan hasil pengujian, Firebase Authentication dan Firebase Cloud Messaging berhasil diimplementasikan pada aplikasi Flutter.

Proses autentikasi pengguna dapat dilakukan menggunakan Firebase Authentication, sedangkan pengiriman push notification dapat dilakukan melalui Postman maupun Backend PHP menggunakan Firebase Cloud Messaging HTTP v1 API.

Notifikasi berhasil dikirim dan diterima oleh perangkat Android menggunakan FCM Token yang diperoleh dari aplikasi.

---

**Project:** Latihan Firebase  
**Framework:** Flutter  
**Backend:** PHP  
**Notification Service:** Firebase Cloud Messaging


#PERTEMUAN 10
# Pertemuan 9 - Pengembangan Web Admin dan Notifikasi Dinamis

Pada pertemuan ini, project dikembangkan dengan menambahkan sistem **Web Admin** untuk mengelola dan mengirim push notification melalui **Firebase Cloud Messaging (FCM)**.

Pengembangan juga dilakukan pada halaman detail notifikasi Flutter agar dapat menampilkan informasi yang lebih lengkap, termasuk poster, deskripsi panjang, kategori, pengirim, dan tombol aksi.

## Fitur Pengembangan

### 1. Web Admin

- Dashboard statistik jumlah user, device, notifikasi, dan notifikasi yang belum dibaca.
- Menampilkan daftar pengguna yang terdaftar.
- Menampilkan daftar perangkat (device).
- Menampilkan riwayat notifikasi.
- Mengirim notifikasi kepada satu user.
- Mengirim notifikasi kepada semua user.
- Mengirim notifikasi menggunakan FCM Topic.
- Mengisi judul dan deskripsi notifikasi.
- Menambahkan URL poster atau gambar pengumuman.
- Menambahkan metadata notifikasi menggunakan format `key=value`.
- Menampilkan hasil request dan response pengiriman notifikasi.

### 2. Notifikasi dengan Konten Dinamis

Notifikasi dapat memuat informasi yang lebih lengkap dan tidak terbatas pada judul serta pesan singkat.

| Data           | Fungsi                     |
| -------------- | -------------------------- |
| `title`        | Judul notifikasi           |
| `body`         | Isi caption atau deskripsi |
| `image_url`    | URL poster atau gambar     |
| `kategori`     | Kategori pengumuman        |
| `sender`       | Nama pengirim informasi    |
| `action_label` | Teks tombol aksi           |
| `action_url`   | Link tujuan tombol aksi    |

### 3. Halaman Detail Notifikasi Flutter

Halaman detail notifikasi diperbarui dengan tampilan yang lebih informatif dan modern.

- Menampilkan kategori notifikasi secara dinamis.
- Menampilkan judul pengumuman.
- Menampilkan nama pengirim.
- Menampilkan poster atau gambar pengumuman.
- Memperbesar gambar menggunakan `InteractiveViewer`.
- Menampilkan caption atau deskripsi panjang.
- Menampilkan tombol aksi berdasarkan data yang dikirim.
- Membuka link eksternal melalui tombol aksi.
- Menggunakan satu halaman detail untuk berbagai jenis pengumuman.

### 4. Integrasi Web Admin, Backend, dan Firebase

Alur pengiriman notifikasi:

1. Admin membuka halaman Web Admin.
2. Admin menentukan penerima notifikasi.
3. Admin mengisi judul, poster, caption, dan data tambahan.
4. Web Admin mengirimkan request ke API backend.
5. Backend memvalidasi dan menyimpan data notifikasi ke database.
6. Backend mengirimkan pesan melalui FCM HTTP v1 API.
7. Firebase meneruskan notifikasi ke perangkat Flutter.
8. Pengguna membuka notifikasi untuk melihat halaman detail.
9. Aplikasi menampilkan konten berdasarkan data yang diterima.
10. Pengguna dapat menekan tombol aksi untuk membuka link tujuan.

## Teknologi yang Digunakan

| Bagian   | Teknologi                                                        |
| -------- | ---------------------------------------------------------------- |
| Mobile   | Flutter, Dart, URL Launcher                                      |
| Backend  | Python, Flask, Google Authentication, HTTP Requests              |
| Database | MySQL                                                            |
| Firebase | Firebase Authentication, Firebase Cloud Messaging (HTTP v1 API)  |

## Struktur Konten Notifikasi

Contoh metadata untuk pengumuman karier:

```text
kategori=Karier
sender=Pusat Karier Global Institute
action_label=Daftar Sekarang
action_url=https://forms.gle/sTU8QJXiED8ScMUZ6
```

Dengan sistem ini, admin dapat mengirim berbagai jenis informasi tanpa harus membuat halaman detail baru untuk setiap jenis pengumuman.

## Hasil Pengembangan

Dokumentasi hasil pengujian Web Admin dan tampilan detail notifikasi.

### 1. Tampilan Web Admin dan Pengiriman Notifikasi

![Web Admin dan pengiriman notifikasi](screenshots/webAdmin.png)

### 2. Tampilan Daftar Users

![Daftar users](screenshots/dataUser.png)

### 3. Tampilan Daftar Devices

![Daftar devices](screenshots/device.png)

### 4. Tampilan Riwayat Notifikasi

![Riwayat notifikasi](screenshots/riwayatNotif.png)

### 5. Tampilan Panel Notifikasi

![Panel notifikasi](screenshots/panel.png)

### 6. Tampilan Detail Notifikasi

![Detail notifikasi](screenshots/detailNotif.jpeg)


## Kesimpulan Pertemuan 9

Pada pertemuan ini, aplikasi dikembangkan dengan menambahkan Web Admin yang terintegrasi dengan backend Python Flask dan Firebase Cloud Messaging.

Sistem notifikasi kini mendukung konten yang lebih dinamis, seperti poster, caption panjang, kategori, informasi pengirim, serta tombol aksi yang mengarahkan pengguna ke halaman eksternal.

Pengembangan ini membuat sistem notifikasi lebih fleksibel karena admin dapat mengirim berbagai jenis pengumuman melalui Web Admin, sedangkan aplikasi Flutter menampilkan kontennya secara otomatis berdasarkan data yang diterima.

---

## Cara Menjalankan Project

Pastikan Flutter SDK dan konfigurasi Firebase sudah tersedia.

Install dependencies:

```bash
flutter pub get
```

Jalankan aplikasi:

```bash
flutter run
```

## Kesimpulan Project

Project ini menunjukkan implementasi Firebase Authentication dan Firebase Cloud Messaging pada aplikasi Flutter, mulai dari autentikasi pengguna, pengelolaan FCM Token, hingga pengembangan sistem pengiriman notifikasi terintegrasi.

Melalui pengembangan pada Pertemuan 8 dan Pertemuan 9, sistem notifikasi tidak hanya menampilkan pesan singkat, tetapi juga mampu menyampaikan informasi yang lebih lengkap dan interaktif melalui poster, deskripsi, serta tombol aksi.
