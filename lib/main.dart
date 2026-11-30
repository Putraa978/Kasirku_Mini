import 'models/models.dart';
import 'models/produk_makanan.dart';
import 'models/produk_minuman.dart';
import 'models/diskon_mixin.dart';
import 'models/keranjang.dart';
import 'models/kasir.dart';

void main() {
  // 1. Inisialisasi Produk
  final nasiGoreng = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 20);
  final esTeh = ProdukMinuman.restok('MNM001', 'Es Teh Manis', 5000, 30, dingin: true);
  final promoAyam = ProdukPromo('PRM001', 'Ayam Bakar Spesial', 'Makanan Berat', 25000, 10, persenPromo: 20);

  print('=== DATA PRODUK ===');
  print(nasiGoreng.tampilkanInfo('- '));
  print(esTeh.tampilkanInfo('- '));
  print('${promoAyam.nama} Harga Asli: Rp${promoAyam.harga.toStringAsFixed(0)} | Harga Diskon(20%): Rp${promoAyam.hargaPromo.toStringAsFixed(0)}');

  // 2. Simulasi Tambah ke Keranjang
  final keranjang = Keranjang();
  keranjang.tambah(nasiGoreng, jumlah: 2);
  keranjang.tambah(esTeh, jumlah: 4);
  keranjang.tambah(promoAyam, jumlah: 1); // Menggunakan harga asli untuk perhitungan transaksi standar saat ini

  // 3. Proses Checkout oleh Kasir
  final kasir = Kasir('Admin Kasir 1');
  final transaksi = kasir.layani(keranjang);

  // 4. Cetak Struk Transaksi
  print('\n=== STRUK TRANSAKSI ===');
  print('ID Transaksi: ${transaksi.idTransaksi}');
  for (final item in transaksi.items) {
    print('${item.produk.nama} x${item.jumlah} = Rp${item.subtotal.toStringAsFixed(0)}');
  }
  print('-------------------------');
  print('Total Keseluruhan: Rp${transaksi.totalHarga.toStringAsFixed(0)}');
}