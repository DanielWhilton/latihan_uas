import 'kendaraan.dart';

class Motor extends Kendaraan {
  int _kapasitasCC;
  String _jenisMotor;
  int _tahun;

  Motor({required super.id, required super.nama, required super.harga, required int kapasitasCC, required String jenisMotor, required int tahun})
      : _kapasitasCC = kapasitasCC,
        _jenisMotor = jenisMotor,
        _tahun = tahun;

  int get getkapasitasCC => _kapasitasCC;
  set setkapasitasCC(int nilai) => _kapasitasCC = nilai;

  String get getjenisMotor => _jenisMotor;
  set setjenisMotor(String nilai) => _jenisMotor = nilai;

  int get gettahun => _tahun;
  set settahun(int nilai) => _tahun = nilai;

  @override
  String get jenis => 'Motor';

  @override
  String get detail => 'Kapasitas mesin (CC): $_kapasitasCC | Jenis motor: $_jenisMotor | Tahun kendaraan: $_tahun';
}
