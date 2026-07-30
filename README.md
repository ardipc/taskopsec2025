# Task OpSec 2025 - DevOps Assessment

Selamat datang di repositori Task OpSec 2025. Repositori ini berisi kumpulan tugas (assessment) yang berkaitan dengan praktik DevOps, Jaringan (Networking), Sistem Administrasi, dan Keamanan.

## Struktur Repositori

Proyek ini terbagi menjadi beberapa bagian utama:

### 1. Soal 1 (Jaringan & Infrastruktur)
Direktori: `soal-1/`

Bagian ini berfokus pada desain dan simulasi infrastruktur jaringan.
- **`data-center-v2.pkt`**: File simulasi jaringan menggunakan Cisco Packet Tracer yang memuat arsitektur Data Center.
- **`topologi.png`**: Representasi visual dari topologi jaringan yang digunakan.

### 2. Soal 2 (Scripting & Otomatisasi Linux)
Direktori: `soal-2/`

Bagian ini memuat kumpulan shell script (`.sh`) yang dirancang untuk otomatisasi, manajemen sistem, dan penyelesaian masalah operasi di lingkungan Linux/Unix.
- Script dikategorikan menjadi beberapa seri (`a-1.sh`, `b-1.sh`, `c-1.sh`, dll.) untuk menangani berbagai skenario manajemen sistem.

### 3. Certificate Authority (CA)
Direktori: `ca/`

Sebuah *Certificate Authority* lokal yang digunakan untuk simulasi penerbitan sertifikat digital (SSL/TLS), konfigurasi HTTPS, atau autentikasi keamanan.
- Terdapat konfigurasi `openssl.cnf` beserta sub-direktori `certs/` dan `private/` untuk mengelola *keys* dan sertifikat.

## Persyaratan Lingkungan (Prerequisites)
Untuk dapat menjalankan dan mengevaluasi isi repositori ini, disarankan untuk menyiapkan perangkat lunak berikut:
- **Cisco Packet Tracer** (untuk mengevaluasi file `.pkt` di Soal 1).
- Lingkungan Linux/Unix atau Windows Subsystem for Linux (WSL) untuk menjalankan Bash shell scripts.
- **OpenSSL** terinstal di sistem Anda untuk berinteraksi dengan konfigurasi pada folder `ca/`.

## Panduan Penggunaan
- **Jaringan**: Buka `data-center-v2.pkt` untuk memeriksa konfigurasi router, switch, dan end-device.
- **Scripting**: Masuk ke direktori `soal-2`, berikan hak eksekusi pada script (misal: `chmod +x a-1.sh`), lalu jalankan dengan `./a-1.sh` untuk melihat hasilnya.
- **Keamanan (CA)**: Gunakan OpenSSL dengan me-referensi file konfigurasi `openssl.cnf` yang ada di direktori `ca/` jika diminta untuk melakukan simulasi *certificate signing*.
