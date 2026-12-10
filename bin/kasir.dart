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

  // Wadah untuk item yang berhasil divalidasi dan dihitung
  final List<({String kode, String nama, int harga, int jumlah, int subtotal})>
  itemDibeli = [];

  // TODO 3: Lookup produk dengan Null Safety
  for (final p in pesananValid) {
    final produk = katalog[p.kode]; // Hasilnya NULLABLE ({...})?

    if (produk == null) {
      pesananDitolak.add('${p.kode}x${p.jumlah} (kode tidak ditemukan)');
      continue;
    }

    // Type Promotion: compiler tahu 'produk' pasti tidak null di bawah ini
    final int subtotal = produk.harga * p.jumlah;
    itemDibeli.add((
      kode: p.kode,
      nama: produk.nama,
      harga: produk.harga,
      jumlah: p.jumlah,
      subtotal: subtotal,
    ));
  }

  // TODO 4: Hitung Total pakai map & fold + Logika Diskon
  final List<int> daftarSubtotal = itemDibeli
      .map((item) => item.subtotal)
      .toList();
  final int total = daftarSubtotal.fold<int>(0, (sum, sub) => sum + sub);

  final int diskon = total >= 100000 ? (total * 10 ~/ 100) : 0;
  final int bayar = total - diskon;

  // TODO 5: Cetak Struk Belanja
  print('\n══════════════ STRUK BELANJA ══════════════');
  if (itemDibeli.isEmpty) {
    print('Tidak ada item yang valid untuk dicetak.');
  } else {
    for (final item in itemDibeli) {
      final nama = item.nama.padRight(24);
      final jumlah = item.jumlah.toString().padLeft(2);
      final sub = item.subtotal.toString().padLeft(10);
      print('$nama  $jumlah x Rp${item.harga.toString().padLeft(8)} = Rp$sub');
    }
  }

  print('──────────────────────────────────────────');
  print('Total'.padRight(32) + 'Rp${total.toString().padLeft(10)}');
  if (diskon > 0) {
    print('Diskon 10%'.padRight(32) + '-Rp${diskon.toString().padLeft(9)}');
  }
  print('TOTAL BAYAR'.padRight(32) + 'Rp${bayar.toString().padLeft(10)}');
  print('══════════════════════════════════════════');

  // Set Kategori (Indikator 2.2)
  // Aman pakai '!' karena itemDibeli hanya berisi kode yang sudah divalidasi ada di katalog
  final Set<String> kategoriDibeli = itemDibeli
      .map((item) => katalog[item.kode]!.kategori)
      .toSet();
  print('Kategori yang dibeli: ${kategoriDibeli.join(", ")}');

  // Daftar Item Ditolak
  if (pesananDitolak.isNotEmpty) {
    print('\n⚠ Item yang ditolak:');
    for (final ditolak in pesananDitolak) {
      print('   • $ditolak');
    }
  }
}
