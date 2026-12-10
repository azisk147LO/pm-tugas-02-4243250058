# Tugas Rutin 2 — Aplikasi Console Kasir Sederhana

## 1. Identitas
- **Nama**  : [Nama Lengkap Kamu]
- **NIM**   : 4243250058
- **Kelas** : [Kelas Kamu, misal: Ilmu Komputer A]
- **MK**    : Pemrograman Mobile (3KOM40215)

## 2. Tangkapan Layar (Screenshot)

### Skenario 1: Pesanan Valid
Input: `P01x2, P03x1, P05x1` (Total di atas Rp100.000, dapat diskon 10%)
![Skenario 1](./docs/skenario1.png)

### Skenario 2: Pesanan Mengandung Kode Salah
Input: `P01x2, P99x1, P03xabc` (Program tidak crash, item ditolak tercatat)
![Skenario 2](./docs/skenario2.png)

## 3. Penjelasan Konsep

Untuk variabel di program ini, saya lebih sering pakai `final` karena nilainya cuma diinisialisasi sekali, contohnya di `katalog` dan `input`. Saya hindari `var` biar tipenya eksplisit, dan `const` nggak bisa dipake buat data yang baru ada pas runtime kayak input user.

Soal null safety, ini ngebantu banget biar app nggak *crash*. Di baris `final produk = katalog[p.kode];`, hasilnya nullable soalnya kuncinya bisa aja nggak ada. Daripada langsung error, saya tangani pakai `if (produk == null)`. Logika yang sama saya terapin pas parsing jumlah di `int.tryParse(parts[1].trim())`. Kalau user salah ketik huruf, method ini balikin `null`, dan saya bisa cek pakai `if (jumlah == null)` buat nolak inputnya.

## 4. Pernyataan Penggunaan AI
Saya menggunakan AI sebagai pendamping belajar untuk memahami alur logika parsing input dan penerapan null safety pada Map. Seluruh kode saya ketik, uji, dan modifikasi sendiri di VS Code. 