import 'diskon.dart';
import 'kendaraan.dart';

class Mobil extends Kendaraan with Diskon {
  int _jumlahKursi;
  String _transmisi;
  int _tahun;

  Mobil({required super.id, required super.nama, required super.harga, required int jumlahKursi, required String transmisi, required int tahun})
      : _jumlahKursi = jumlahKursi,
        _transmisi = transmisi,
        _tahun = tahun;

  int get getjumlahKursi => _jumlahKursi;
  set setjumlahKursi(int nilai) => _jumlahKursi = nilai;

  String get gettransmisi => _transmisi;
  set settransmisi(String nilai) => _transmisi = nilai;

  int get gettahun => _tahun;
  set settahun(int nilai) => _tahun = nilai;

  @override
  String get jenis => 'Mobil';

  @override
  String get detail => 'Jumlah kursi: $_jumlahKursi | Jenis transmisi: $_transmisi | Tahun kendaraan: $_tahun';
}
