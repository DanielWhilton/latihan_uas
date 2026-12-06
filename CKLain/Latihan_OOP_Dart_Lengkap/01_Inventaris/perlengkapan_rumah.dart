import 'barang.dart';

class PerlengkapanRumah extends Barang {
  String _bahan;

  PerlengkapanRumah({required super.id, required super.nama, required super.harga, required super.stok, required super.gudang, required String bahan})
      : _bahan = bahan;

  String get getbahan => _bahan;
  set setbahan(String nilai) => _bahan = nilai;

  @override
  String get jenis => 'Perlengkapan Rumah';

  @override
  String get detail => 'Bahan: $_bahan';
}
