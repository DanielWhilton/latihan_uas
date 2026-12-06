import 'transaksi_laundry.dart';

class CuciSetrika extends TransaksiLaundry {
  double _beratKg;
  String _jenisSetrika;
  String _estimasiPengerjaan;

  CuciSetrika({required super.id, required super.nama, required super.harga, required double beratKg, required String jenisSetrika, required String estimasiPengerjaan})
      : _beratKg = beratKg,
        _jenisSetrika = jenisSetrika,
        _estimasiPengerjaan = estimasiPengerjaan;

  double get getberatKg => _beratKg;
  set setberatKg(double nilai) => _beratKg = nilai;

  String get getjenisSetrika => _jenisSetrika;
  set setjenisSetrika(String nilai) => _jenisSetrika = nilai;

  String get getestimasiPengerjaan => _estimasiPengerjaan;
  set setestimasiPengerjaan(String nilai) => _estimasiPengerjaan = nilai;

  @override
  String get jenis => 'Cuci Setrika';

  @override
  String get detail => 'Berat pakaian (kg): $_beratKg | Jenis setrika: $_jenisSetrika | Estimasi pengerjaan: $_estimasiPengerjaan';
}
