import 'dart:io';

void main() {
  final Map<String, ({String nama, String kategori, int harga})> katalog = {
    'P01': (nama: 'Kopi Sidikalang 250 g', kategori: 'Kopi', harga: 45000),
    'P02': (nama: 'Kopi Gayo 250 g', kategori: 'Kopi', harga: 55000),
    'P03': (nama: 'Teh Kayu Aro 100 g', kategori: 'Teh', harga: 25000),
    'P04': (nama: 'Gula Aren 500 g', kategori: 'Pemanis', harga: 30000),
    'P05': (nama: 'Bolu Meranti', kategori: 'Makanan', harga: 80000),
  };

  print('KATALOG TOKO');
  print('--------------------------------------------------');
  print('| KODE | NAMA PRODUK               | HARGA      |');
  print('--------------------------------------------------');
  for (final entry in katalog.entries) {
    final kode = entry.key.padRight(4);
    final nama = entry.value.nama.padRight(25);
    final harga = entry.value.harga.toString().padLeft(10);
    print('| $kode | $nama | Rp$harga |');
  }
  print('--------------------------------------------------');

  stdout.write('Pesanan (contoh: P01x2, P03x1): ');
  final String input = stdin.readLineSync() ?? '';

  // Wadah untuk menyimpan pesanan yang valid
  final List<({String kode, int jumlah})> pesananValid = [];

  // Wadah untuk mencatat pesanan yang salah/ditolak
  final List<String> pesananDitolak = [];

  // Pecah input berdasarkan koma
  final List<String> items = input.split(',');

  for (final item in items) {
    final String trimmed = item.trim();

    // Lewati jika user hanya mengetik spasi atau koma kosong
    if (trimmed.isEmpty) continue;

    // Pecah berdasarkan huruf 'x' (misal: 'P01x2' -> ['P01', '2'])
    final List<String> parts = trimmed.split('x');

    // Validasi format: harus ada kode dan jumlah (tepat 2 bagian)
    if (parts.length != 2) {
      pesananDitolak.add('$trimmed (format salah)');
      continue;
    }

    final String kode = parts[0].trim().toUpperCase();
    final int? jumlah = int.tryParse(parts[1].trim());

    // Validasi jumlah: harus angka dan lebih dari 0
    if (jumlah == null || jumlah <= 0) {
      pesananDitolak.add('$trimmed (jumlah tidak valid)');
      continue;
    }

    // Validasi kode tidak boleh kosong (FIX: taruh DI SINI, setelah 'kode' dibuat)
    if (kode.isEmpty) {
      pesananDitolak.add('$trimmed (kode produk kosong)');
      continue;
    }

    // Jika lolos semua validasi, masukkan ke daftar valid
    pesananValid.add((kode: kode, jumlah: jumlah));
  }

  // --- DEBUGGING SEMENTARA (Akan dihapus di Batch berikutnya) ---
  print('\n[DEBUG] Pesanan Valid: $pesananValid');
  print('[DEBUG] Pesanan Ditolak: $pesananDitolak');
  // -------------------------------------------------------------

  // TODO 3: cari produk dengan katalog[kode]. Hasilnya NULLABLE:
  //         tangani kode yang tidak ada tanpa membuat program crash.

  // TODO 4: hitung subtotal tiap item (map) dan total (fold);
  //         beri diskon 10% jika total >= 100000.

  // TODO 5: cetak struk, Set kategori yang dibeli, dan daftar item yang ditolak.
}
