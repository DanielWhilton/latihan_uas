abstract class TransaksiLaundry {
  int _id;
  String _nama;
  double _harga;

  TransaksiLaundry({required int id, required String nama, required double harga})
      : _id = id,
        _nama = nama,
        _harga = harga;

  int get getid => _id;
  set setid(int nilai) => _id = nilai;

  String get getnama => _nama;
  set setnama(String nilai) => _nama = nilai;

  double get getharga => _harga;
  set setharga(double nilai) => _harga = nilai;

  String get jenis;
  String get detail;
}
