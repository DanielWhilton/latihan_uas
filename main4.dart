import 'dart:io';

import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main() {
  bool jalan = true;
  List<Produk> katalog = [];
  int nomor = 1;

  tampilmenu() {
    stdout.writeln('==================');
    stdout.writeln('--Supermarket Apa Adanya--');
    stdout.writeln('==================');
    stdout.writeln('1. Tambah Produk');
    stdout.writeln('2. Lihat Produk');
    stdout.writeln('3. Hapus Produk');
    stdout.writeln('==================');
  }

  tambahproduk() {
    stdout.writeln('');
  }

} 