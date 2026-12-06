import 'tiket_bioskop.dart';

class TiketReguler extends TiketBioskop {
  int _studio;
  String _kursi;
  String _jadwal;

  TiketReguler({required super.id, required super.nama, required super.harga, required int studio, required String kursi, required String jadwal})
      : _studio = studio,
        _kursi = kursi,
        _jadwal = jadwal;

  int get getstudio => _studio;
  set setstudio(int nilai) => _studio = nilai;

  String get getkursi => _kursi;
  set setkursi(String nilai) => _kursi = nilai;

  String get getjadwal => _jadwal;
  set setjadwal(String nilai) => _jadwal = nilai;

  @override
  String get jenis => 'Tiket Reguler';

  @override
  String get detail => 'Nomor studio: $_studio | Nomor kursi: $_kursi | Jadwal film: $_jadwal';
}
