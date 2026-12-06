abstract class Barang {
  int _id;
  String _nama;
  double _harga;
  int _stok;
  String _gudang;

  Barang({
    required int id,
    required String nama,
    required double harga,
    required int stok,
    required String gudang,
  })  : _id = id,
        _nama = nama,
        _harga = harga,
        _stok = stok,
        _gudang = gudang;

  int get getid => _id;
  set setid(int nilai) => _id = nilai;

  String get getnama => _nama;
  set setnama(String nilai) => _nama = nilai;

  double get getharga => _harga;
  set setharga(double nilai) => _harga = nilai;

  int get getstok => _stok;
  set setstok(int nilai) => _stok = nilai;

  String get getgudang => _gudang;
  set setgudang(String nilai) => _gudang = nilai;

  String get jenis;
  String get detail;
}
