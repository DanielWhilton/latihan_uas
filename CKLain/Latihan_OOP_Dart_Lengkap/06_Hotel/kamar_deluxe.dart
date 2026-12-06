import 'diskon.dart';
import 'kamar.dart';

class KamarDeluxe extends Kamar with Diskon {
  int _kapasitasOrang;
  String _fasilitasTambahan;

  KamarDeluxe({required super.id, required super.nama, required super.harga, required int kapasitasOrang, required String fasilitasTambahan})
      : _kapasitasOrang = kapasitasOrang,
        _fasilitasTambahan = fasilitasTambahan;

  int get getkapasitasOrang => _kapasitasOrang;
  set setkapasitasOrang(int nilai) => _kapasitasOrang = nilai;

  String get getfasilitasTambahan => _fasilitasTambahan;
  set setfasilitasTambahan(String nilai) => _fasilitasTambahan = nilai;

  @override
  String get jenis => 'Kamar Deluxe';

  @override
  String get detail => 'Kapasitas orang: $_kapasitasOrang | Fasilitas tambahan: $_fasilitasTambahan';
}
