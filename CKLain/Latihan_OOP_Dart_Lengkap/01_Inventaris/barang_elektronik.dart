import 'diskon.dart';
import 'barang.dart';

class BarangElektronik extends Barang with Diskon {
  String _merek;

  BarangElektronik({required super.id, required super.nama, required super.harga, required super.stok, required super.gudang, required String merek})
      : _merek = merek;

  String get getmerek => _merek;
  set setmerek(String nilai) => _merek = nilai;

  @override
  String get jenis => 'Elektronik';

  @override
  String get detail => 'Merek: $_merek';
}
