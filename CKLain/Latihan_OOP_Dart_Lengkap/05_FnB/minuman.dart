import 'menu.dart';

class Minuman extends Menu {
  String _ukuran;
  String _jenisMinuman;
  int _volumeMl;

  Minuman({required super.id, required super.nama, required super.harga, required String ukuran, required String jenisMinuman, required int volumeMl})
      : _ukuran = ukuran,
        _jenisMinuman = jenisMinuman,
        _volumeMl = volumeMl;

  String get getukuran => _ukuran;
  set setukuran(String nilai) => _ukuran = nilai;

  String get getjenisMinuman => _jenisMinuman;
  set setjenisMinuman(String nilai) => _jenisMinuman = nilai;

  int get getvolumeMl => _volumeMl;
  set setvolumeMl(int nilai) => _volumeMl = nilai;

  @override
  String get jenis => 'Minuman';

  @override
  String get detail => 'Ukuran minuman: $_ukuran | Jenis minuman (panas/dingin): $_jenisMinuman | Volume minuman (ml): $_volumeMl';
}
