import 'barang.dart';

class PeralatanKantor extends Barang {
  String _jenis;

  PeralatanKantor({required super.id, required super.nama, required super.harga, required super.stok, required super.gudang, required String jenis})
      : _jenis = jenis;

  String get getjenis => _jenis;
  set setjenis(String nilai) => _jenis = nilai;

  @override
  String get jenis => 'Peralatan Kantor';

  @override
  String get detail => 'Jenis peralatan: $_jenis';
}
