import 'diskon.dart';
import 'layanan_salon.dart';

class PerawatanRambut extends LayananSalon with Diskon {
  String _jenisPerawatan;
  int _durasiMenit;

  PerawatanRambut({required super.id, required super.nama, required super.harga, required String jenisPerawatan, required int durasiMenit})
      : _jenisPerawatan = jenisPerawatan,
        _durasiMenit = durasiMenit;

  String get getjenisPerawatan => _jenisPerawatan;
  set setjenisPerawatan(String nilai) => _jenisPerawatan = nilai;

  int get getdurasiMenit => _durasiMenit;
  set setdurasiMenit(int nilai) => _durasiMenit = nilai;

  @override
  String get jenis => 'Perawatan Rambut';

  @override
  String get detail => 'Jenis perawatan: $_jenisPerawatan | Durasi perawatan (menit): $_durasiMenit';
}
