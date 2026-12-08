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

![Daftar devices](screenshots/devices.png)

### 4. Tampilan Riwayat Notifikasi

![Riwayat notifikasi](screenshots/riwayatNotif.png)

### 5. Tampilan Panel Notifikasi

![Panel notifikasi](screenshots/panel.png)

### 6. Tampilan Detail Notifikasi

![Detail notifikasi](screenshots/detailNotif.png)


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
