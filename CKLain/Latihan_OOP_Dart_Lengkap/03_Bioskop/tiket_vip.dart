import 'diskon.dart';
import 'tiket_bioskop.dart';

class TiketVIP extends TiketBioskop with Diskon {
  int _studio;
  String _kursi;
  String _fasilitas;

  TiketVIP({required super.id, required super.nama, required super.harga, required int studio, required String kursi, required String fasilitas})
      : _studio = studio,
        _kursi = kursi,
        _fasilitas = fasilitas;

  int get getstudio => _studio;
  set setstudio(int nilai) => _studio = nilai;

  String get getkursi => _kursi;
  set setkursi(String nilai) => _kursi = nilai;

  String get getfasilitas => _fasilitas;
  set setfasilitas(String nilai) => _fasilitas = nilai;

  @override
  String get jenis => 'Tiket VIP';

  @override
  String get detail => 'Nomor studio: $_studio | Nomor kursi: $_kursi | Fasilitas VIP: $_fasilitas';
}
