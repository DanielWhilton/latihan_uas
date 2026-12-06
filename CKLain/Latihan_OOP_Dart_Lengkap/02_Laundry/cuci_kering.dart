import 'diskon.dart';
import 'transaksi_laundry.dart';

class CuciKering extends TransaksiLaundry with Diskon {
  double _beratKg;
  String _jenisPewangi;

  CuciKering({required super.id, required super.nama, required super.harga, required double beratKg, required String jenisPewangi})
      : _beratKg = beratKg,
        _jenisPewangi = jenisPewangi;

  double get getberatKg => _beratKg;
  set setberatKg(double nilai) => _beratKg = nilai;

  String get getjenisPewangi => _jenisPewangi;
  set setjenisPewangi(String nilai) => _jenisPewangi = nilai;

  @override
  String get jenis => 'Cuci Kering';

  @override
  String get detail => 'Berat pakaian (kg): $_beratKg | Jenis pewangi: $_jenisPewangi';
}
