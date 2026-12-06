import 'kamar.dart';

class KamarStandard extends Kamar {
  int _kapasitasOrang;
  String _fasilitas;

  KamarStandard({required super.id, required super.nama, required super.harga, required int kapasitasOrang, required String fasilitas})
      : _kapasitasOrang = kapasitasOrang,
        _fasilitas = fasilitas;

  int get getkapasitasOrang => _kapasitasOrang;
  set setkapasitasOrang(int nilai) => _kapasitasOrang = nilai;

  String get getfasilitas => _fasilitas;
  set setfasilitas(String nilai) => _fasilitas = nilai;

  @override
  String get jenis => 'Kamar Standard';

  @override
  String get detail => 'Kapasitas orang: $_kapasitasOrang | Fasilitas kamar: $_fasilitas';
}
