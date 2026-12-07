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

  // TODO 2: pecah input dengan split(',') lalu split('x') untuk tiap item.

  // TODO 3: cari produk dengan katalog[kode]. Hasilnya NULLABLE:
  //         tangani kode yang tidak ada tanpa membuat program crash.

  // TODO 4: hitung subtotal tiap item (map) dan total (fold);
  //         beri diskon 10% jika total >= 100000.

  // TODO 5: cetak struk, Set kategori yang dibeli, dan daftar item yang ditolak.

  print(input); // hapus baris ini setelah TODO selesai
}
