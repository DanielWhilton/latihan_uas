import 'layanan_salon.dart';

class PotongRambut extends LayananSalon {
  String _namaStylist;
  String _jenisPotongan;
  String _estimasiWaktu;

  PotongRambut({required super.id, required super.nama, required super.harga, required String namaStylist, required String jenisPotongan, required String estimasiWaktu})
      : _namaStylist = namaStylist,
        _jenisPotongan = jenisPotongan,
        _estimasiWaktu = estimasiWaktu;

  String get getnamaStylist => _namaStylist;
  set setnamaStylist(String nilai) => _namaStylist = nilai;

  String get getjenisPotongan => _jenisPotongan;
  set setjenisPotongan(String nilai) => _jenisPotongan = nilai;

  String get getestimasiWaktu => _estimasiWaktu;
  set setestimasiWaktu(String nilai) => _estimasiWaktu = nilai;

  @override
  String get jenis => 'Potong Rambut';

  @override
  String get detail => 'Nama stylist: $_namaStylist | Jenis potongan: $_jenisPotongan | Estimasi waktu pengerjaan: $_estimasiWaktu';
}
