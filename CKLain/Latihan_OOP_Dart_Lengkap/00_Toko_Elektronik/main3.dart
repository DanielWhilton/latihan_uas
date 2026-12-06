import 'dart:io';

import 'produk_elektronik.dart';
import 'laptop.dart';
import 'smartphone.dart';

String bacaTeks(String pesan) {
  stdout.write(pesan);
  return stdin.readLineSync()?.trim() ?? '';
}

int bacaInt(String pesan) {
  while (true) {
    stdout.write(pesan);
    final nilai = int.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (nilai != null) return nilai;
    print('Masukkan angka bulat yang valid.');
  }
}

double bacaDouble(String pesan) {
  while (true) {
    stdout.write(pesan);
    final nilai = double.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (nilai != null) return nilai;
    print('Masukkan angka yang valid.');
  }
}

int bacaPersenDiskon() {
  while (true) {
    final persen = bacaInt('Persentase diskon (0-100): ');
    if (persen >= 0 && persen <= 100) return persen;
    print('Diskon harus berada antara 0 sampai 100 persen.');
  }
}


void main() {
  bool jalan = true;
  List<ProdukElektronik> katalog = [];
  int nomor = 1;

  void tampilmenu() {
    stdout.writeln('================================');
    stdout.writeln('SISTEM MANAJEMEN TOKO ELEKTRONIK');
    stdout.writeln('================================');
    stdout.writeln('1. Tambah Data');
    stdout.writeln('2. Lihat Data');
    stdout.writeln('3. Hapus Data');
    stdout.writeln('4. Keluar');
    stdout.writeln('================================');
  }

  void tambahData() {
    stdout.writeln('\n-- TAMBAH DATA --');
    stdout.writeln('1. Laptop');
    stdout.writeln('2. Smartphone');
    final pilihan = bacaInt('Pilih jenis data (1/2): ');

    switch (pilihan) {
      case 1:
        final nama = bacaTeks('Nama produk: ');
        final harga = bacaDouble('Harga produk: ');
        if (harga < 0) {
          print('Harga tidak boleh negatif.');
          return;
        }
        final nilai_ram = bacaTeks('Kapasitas RAM: ');
        final dataBaru = Laptop(id: nomor, nama: nama, harga: harga, ram: nilai_ram);
        final adaDiskon = bacaTeks('Apakah ada diskon? (ya/tidak): ');
        if (adaDiskon.toLowerCase() == 'ya') {
          final persen = bacaPersenDiskon();
          dataBaru.sethargadiskon = dataBaru.hargaDiskon(persen, dataBaru.getharga);
        }
        katalog.add(dataBaru);
        nomor++;
        print('Data berhasil ditambahkan.');
        break;

      case 2:
        final nama = bacaTeks('Nama produk: ');
        final harga = bacaDouble('Harga produk: ');
        if (harga < 0) {
          print('Harga tidak boleh negatif.');
          return;
        }
        final nilai_penyimpanan = bacaTeks('Kapasitas penyimpanan: ');
        final dataBaru = Smartphone(id: nomor, nama: nama, harga: harga, penyimpanan: nilai_penyimpanan);
        katalog.add(dataBaru);
        nomor++;
        print('Data berhasil ditambahkan.');
        break;

      default:
        print('Pilihan jenis data tidak tersedia.');
    }
  }

  void lihatData() {
    stdout.writeln('\n-- DAFTAR DATA --');
    if (katalog.isEmpty) {
      print('Data masih kosong.');
      return;
    }
    var urutan = 1;
    for (final element in katalog) {
      var keteranganDiskon = '';
      if (element is Laptop && element.gethargadiskon > 0) {
        keteranganDiskon = ' | Harga setelah diskon: Rp${element.gethargadiskon}';
      }
      print('${urutan}. ID: ${element.getid} | Jenis: ${element.jenis} | Nama: ${element.getnama} | Harga: Rp${element.getharga} | ${element.detail}${keteranganDiskon}');
      urutan++;
    }
  }

  void hapusData() {
    if (katalog.isEmpty) {
      print('Data masih kosong.');
      return;
    }
    lihatData();
    final idHapus = bacaInt('Masukkan ID yang ingin dihapus: ');
    var posisi = -1;
    for (var i = 0; i < katalog.length; i++) {
      if (katalog[i].getid == idHapus) {
        posisi = i;
        break;
      }
    }
    if (posisi == -1) {
      print('Data dengan ID tersebut tidak ditemukan.');
      return;
    }
    final konfirmasi = bacaTeks('Yakin menghapus ${katalog[posisi].getnama}? (ya/tidak): ');
    if (konfirmasi.toLowerCase() == 'ya') {
      katalog.removeAt(posisi);
      print('Data berhasil dihapus.');
    } else {
      print('Penghapusan dibatalkan.');
    }
  }

  while (jalan) {
    tampilmenu();
    final pilihan = bacaInt('Pilih menu (1/2/3/4): ');
    switch (pilihan) {
      case 1:
        tambahData();
        break;
      case 2:
        lihatData();
        break;
      case 3:
        hapusData();
        break;
      case 4:
        jalan = false;
        print('Program selesai.');
        break;
      default:
        print('Pilihan menu tidak tersedia.');
    }
    stdout.writeln();
  }
}
