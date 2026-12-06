import 'diskon.dart';
import 'menu.dart';

class Makanan extends Menu with Diskon {
  String _kategori;
  String _tingkatKepedasan;

  Makanan({required super.id, required super.nama, required super.harga, required String kategori, required String tingkatKepedasan})
      : _kategori = kategori,
        _tingkatKepedasan = tingkatKepedasan;

  String get getkategori => _kategori;
  set setkategori(String nilai) => _kategori = nilai;

  String get gettingkatKepedasan => _tingkatKepedasan;
  set settingkatKepedasan(String nilai) => _tingkatKepedasan = nilai;

  @override
  String get jenis => 'Makanan';

  @override
  String get detail => 'Kategori makanan: $_kategori | Tingkat kepedasan: $_tingkatKepedasan';
}
