import 'produk_elektronik.dart';

class Smartphone extends ProdukElektronik {
  String _penyimpanan;

  Smartphone({required super.id, required super.nama, required super.harga, required String penyimpanan})
      : _penyimpanan = penyimpanan;

  String get getpenyimpanan => _penyimpanan;
  set setpenyimpanan(String nilai) => _penyimpanan = nilai;

  @override
  String get jenis => 'Smartphone';

  @override
  String get detail => 'Kapasitas penyimpanan: $_penyimpanan';
}
