abstract class Produk {
  final String kode;
  String nama;
  String kategori;
  double _harga;
  int _stok;
  bool tersedia;

  Produk(this.kode, this.nama, this.kategori, double harga, int stok)
      : _harga = harga,
        _stok = stok,
        tersedia = stok > 0;

  Produk.baru(String kode, String nama, String kategori, double harga)
      : this(kode, nama, kategori, harga, 0);

  Produk.restok(String kode, String nama, String kategori, double harga, int stokAwal)
      : this(kode, nama, kategori, harga, stokAwal);

  double get harga => _harga;
  int get stok => _stok;

  set harga(double nilai) {
    if (nilai < 0) throw ArgumentError('Harga tidak boleh negatif');
    _harga = nilai;
  }

  String tampilkanInfo(String prefix) => '$prefix$nama Rp${harga.toStringAsFixed(0)}';

  void tambahStok(int jumlah, [String? catatan]) {
    _stok += jumlah;
    tersedia = _stok > 0;
    if (catatan != null) print('Catatan restok: $catatan');
  }

  void aturDiskon({required double persen, String? alasan}) {
    final potongan = harga * persen / 100;
    harga = harga - potongan;
    print('Diskon $persen diterapkan${alasan != null ? ' ($alasan)' : ''}');
  }

  String cetakStruk({bool includeDiskon = false}) {
    final buffer = StringBuffer()
      ..writeln('$nama ($kategori)')
      ..writeln('Harga: Rp${harga.toStringAsFixed(0)}')
      ..writeln('Stok tersisa: $_stok');
    return buffer.toString();
  }
}