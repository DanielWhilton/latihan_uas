mixin Diskon {
  double _hargadiskon = 0;

  double hargaDiskon(int persen, double harga) {
    if (persen < 0 || persen > 100) {
      throw ArgumentError('Diskon harus antara 0 sampai 100 persen');
    }
    return harga - (harga * persen / 100);
  }

  double get gethargadiskon => _hargadiskon;
  set sethargadiskon(double nilai) => _hargadiskon = nilai;
}
