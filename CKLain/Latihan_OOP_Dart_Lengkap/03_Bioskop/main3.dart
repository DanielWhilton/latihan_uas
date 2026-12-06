import 'dart:io';

import 'tiket_bioskop.dart';
import 'tiket_reguler.dart';
import 'tiket_vip.dart';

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
  List<TiketBioskop> tiket = [];
  int nomor = 1;

  void tampilmenu() {
    stdout.writeln('================================');
    stdout.writeln('SISTEM PEMESANAN TIKET BIOSKOP');
    stdout.writeln('================================');
    stdout.writeln('1. Tambah Data');
    stdout.writeln('2. Lihat Data');
    stdout.writeln('3. Hapus Data');
    stdout.writeln('4. Keluar');
    stdout.writeln('================================');
  }

  void tambahData() {
    stdout.writeln('\n-- TAMBAH DATA --');
    stdout.writeln('1. Tiket Reguler');
    stdout.writeln('2. Tiket VIP');
    final pilihan = bacaInt('Pilih jenis data (1/2): ');

    switch (pilihan) {
      case 1:
        final nama = bacaTeks('Nama film: ');
        final harga = bacaDouble('Harga tiket: ');
        if (harga < 0) {
          print('Harga tidak boleh negatif.');
          return;
        }
        final nilai_studio = bacaInt('Nomor studio: ');
        final nilai_kursi = bacaTeks('Nomor kursi: ');
        final nilai_jadwal = bacaTeks('Jadwal film: ');
        final dataBaru = TiketReguler(id: nomor, nama: nama, harga: harga, studio: nilai_studio, kursi: nilai_kursi, jadwal: nilai_jadwal);
        tiket.add(dataBaru);
        nomor++;
        print('Data berhasil ditambahkan.');
        break;

      case 2:
        final nama = bacaTeks('Nama film: ');
        final harga = bacaDouble('Harga tiket: ');
        if (harga < 0) {
          print('Harga tidak boleh negatif.');
          return;
        }
        final nilai_studio = bacaInt('Nomor studio: ');
        final nilai_kursi = bacaTeks('Nomor kursi: ');
        final nilai_fasilitas = bacaTeks('Fasilitas VIP: ');
        final dataBaru = TiketVIP(id: nomor, nama: nama, harga: harga, studio: nilai_studio, kursi: nilai_kursi, fasilitas: nilai_fasilitas);
        final adaDiskon = bacaTeks('Apakah ada diskon? (ya/tidak): ');
        if (adaDiskon.toLowerCase() == 'ya') {
          final persen = bacaPersenDiskon();
          dataBaru.sethargadiskon = dataBaru.hargaDiskon(persen, dataBaru.getharga);
        }
        tiket.add(dataBaru);
        nomor++;
        print('Data berhasil ditambahkan.');
        break;

      default:
        print('Pilihan jenis data tidak tersedia.');
    }
  }

  void lihatData() {
    stdout.writeln('\n-- DAFTAR DATA --');
    if (tiket.isEmpty) {
      print('Data masih kosong.');
      return;
    }
    var urutan = 1;
    for (final element in tiket) {
      var keteranganDiskon = '';
      if (element is TiketVIP && element.gethargadiskon > 0) {
        keteranganDiskon = ' | Harga setelah diskon: Rp${element.gethargadiskon}';
      }
      print('${urutan}. ID: ${element.getid} | Jenis: ${element.jenis} | Nama: ${element.getnama} | Harga: Rp${element.getharga} | ${element.detail}${keteranganDiskon}');
      urutan++;
    }
  }

  void hapusData() {
    if (tiket.isEmpty) {
      print('Data masih kosong.');
      return;
    }
    lihatData();
    final idHapus = bacaInt('Masukkan ID yang ingin dihapus: ');
    var posisi = -1;
    for (var i = 0; i < tiket.length; i++) {
      if (tiket[i].getid == idHapus) {
        posisi = i;
        break;
      }
    }
    if (posisi == -1) {
      print('Data dengan ID tersebut tidak ditemukan.');
      return;
    }
    final konfirmasi = bacaTeks('Yakin menghapus ${tiket[posisi].getnama}? (ya/tidak): ');
    if (konfirmasi.toLowerCase() == 'ya') {
      tiket.removeAt(posisi);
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
