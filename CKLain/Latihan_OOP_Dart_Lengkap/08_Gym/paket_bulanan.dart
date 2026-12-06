import 'membership.dart';

class PaketBulanan extends Membership {
  int _durasiBulan;
  String _fasilitas;

  PaketBulanan({required super.id, required super.nama, required super.harga, required int durasiBulan, required String fasilitas})
      : _durasiBulan = durasiBulan,
        _fasilitas = fasilitas;

  int get getdurasiBulan => _durasiBulan;
  set setdurasiBulan(int nilai) => _durasiBulan = nilai;

  String get getfasilitas => _fasilitas;
  set setfasilitas(String nilai) => _fasilitas = nilai;

  @override
  String get jenis => 'Paket Bulanan';

  @override
  String get detail => 'Durasi keanggotaan (bulan): $_durasiBulan | Fasilitas yang didapatkan: $_fasilitas';
}
