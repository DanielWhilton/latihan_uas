import 'diskon.dart';
import 'produk_elektronik.dart';

class Laptop extends ProdukElektronik with Diskon {
  String _ram;

  Laptop({required super.id, required super.nama, required super.harga, required String ram})
      : _ram = ram;

  String get getram => _ram;
  set setram(String nilai) => _ram = nilai;

  @override
  String get jenis => 'Laptop';

  @override
  String get detail => 'Kapasitas RAM: $_ram';
}
