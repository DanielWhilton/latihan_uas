import 'diskon.dart';
import 'membership.dart';

class PaketTahunan extends Membership with Diskon {
  int _durasiBulan;
  String _fasilitasTambahan;

  PaketTahunan({required super.id, required super.nama, required super.harga, required int durasiBulan, required String fasilitasTambahan})
      : _durasiBulan = durasiBulan,
        _fasilitasTambahan = fasilitasTambahan;

  int get getdurasiBulan => _durasiBulan;
  set setdurasiBulan(int nilai) => _durasiBulan = nilai;

  String get getfasilitasTambahan => _fasilitasTambahan;
  set setfasilitasTambahan(String nilai) => _fasilitasTambahan = nilai;

  @override
  String get jenis => 'Paket Tahunan';

  @override
  String get detail => 'Durasi keanggotaan (bulan): $_durasiBulan | Fasilitas tambahan: $_fasilitasTambahan';
}
