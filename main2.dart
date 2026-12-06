import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main() {
  var idBerikutnya = 1;
  final List<Produk> katalog = [];
  var jalan = true;

  while (jalan) {
    tampilMenu();
    final pilihan = bacaInput('Pilih menu: ');

    switch (pilihan) {
      case '1':
        print('\nPilih jenis produk:');
        print('1. Susu steril');
        print('2. Susu UHT');
        final jenis = bacaInput('Jenis produk: ');
        final nama = bacaInput('Nama produk: ');
        final harga = double.tryParse(bacaInput('Harga produk: '));

        if (harga == null) {
          print('Harga harus berupa angka.');
          break;
        }

        if (jenis == '1') {
          final kemasan = bacaInput('Jenis kemasan: ');
          katalog.add(Produksususteril(
            id: idBerikutnya,
            nama: nama,
            harga: harga,
            kemasan: kemasan,
          ));
        } else if (jenis == '2') {
          final rasa = bacaInput('Rasa: ');
          katalog.add(Produksusuuht(
            id: idBerikutnya,
            nama: nama,
            harga: harga,
            rasa: rasa,
          ));
        } else {
          print('Jenis produk tidak tersedia.');
          break;
        }

        idBerikutnya++;
        print('Produk berhasil ditambahkan.');
        break;

      case '2':
        tampilkanProduk(katalog);
        break;

      case '3':
        if (katalog.isEmpty) {
          print('Katalog masih kosong.');
          break;
        }

        final idHapus = int.tryParse(bacaInput('Masukkan ID produk: '));
        if (idHapus == null) {
          print('ID harus berupa angka.');
          break;
        }

        final jumlahAwal = katalog.length;
        katalog.removeWhere((produk) => produk.getid == idHapus);
        print(katalog.length < jumlahAwal
            ? 'Produk berhasil dihapus.'
            : 'Produk dengan ID tersebut tidak ditemukan.');
        break;

      case '4':
        jalan = false;
        print('Program selesai.');
        break;

      default:
        print('Pilihan menu tidak tersedia.');
    }
  }
}

String bacaInput(String pesan) {
  stdout.write(pesan);
  return stdin.readLineSync()?.trim() ?? '';
}

void tampilMenu() {
  print('\n===============================================');
  print('          SISTEM SUPERMARKET APA ADANYA');
  print('===============================================');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
  print('4. Keluar');
}

void tampilkanProduk(List<Produk> katalog) {
  if (katalog.isEmpty) {
    print('Katalog masih kosong. Silakan tambahkan produk melalui menu.');
    return;
  }

  for (final produk in katalog) {
    var detail = '';
    if (produk is Produksususteril) {
      detail = 'Kemasan: ${produk.getkemasan}';
    } else if (produk is Produksusuuht) {
      detail = 'Rasa: ${produk.getrasa}';
    }

    print(
      'ID: ${produk.getid} | Nama: ${produk.getnama} | '
      'Harga: ${produk.getharga} | $detail',
    );
  }
}