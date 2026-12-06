import 'dart:io';

import 'layanan_salon.dart';
import 'potong_rambut.dart';
import 'perawatan_rambut.dart';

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
  List<LayananSalon> layanan = [];
  int nomor = 1;

  void tampilmenu() {
    stdout.writeln('================================');
    stdout.writeln('SISTEM MANAJEMEN SALON');
    stdout.writeln('================================');
    stdout.writeln('1. Tambah Data');
    stdout.writeln('2. Lihat Data');
    stdout.writeln('3. Hapus Data');
    stdout.writeln('4. Keluar');
    stdout.writeln('================================');
  }

  void tambahData() {
    stdout.writeln('\n-- TAMBAH DATA --');
    stdout.writeln('1. Potong Rambut');
    stdout.writeln('2. Perawatan Rambut');
    final pilihan = bacaInt('Pilih jenis data (1/2): ');

    switch (pilihan) {
      case 1:
        final nama = bacaTeks('Nama layanan: ');
        final harga = bacaDouble('Harga layanan: ');
        if (harga < 0) {
          print('Harga tidak boleh negatif.');
          return;
        }
        final nilai_namaStylist = bacaTeks('Nama stylist: ');
        final nilai_jenisPotongan = bacaTeks('Jenis potongan: ');
        final nilai_estimasiWaktu = bacaTeks('Estimasi waktu pengerjaan: ');
        final dataBaru = PotongRambut(id: nomor, nama: nama, harga: harga, namaStylist: nilai_namaStylist, jenisPotongan: nilai_jenisPotongan, estimasiWaktu: nilai_estimasiWaktu);
        layanan.add(dataBaru);
        nomor++;
        print('Data berhasil ditambahkan.');
        break;

      case 2:
        final nama = bacaTeks('Nama layanan: ');
        final harga = bacaDouble('Harga layanan: ');
        if (harga < 0) {
          print('Harga tidak boleh negatif.');
          return;
        }
        final nilai_jenisPerawatan = bacaTeks('Jenis perawatan: ');
        final nilai_durasiMenit = bacaInt('Durasi perawatan (menit): ');
        final dataBaru = PerawatanRambut(id: nomor, nama: nama, harga: harga, jenisPerawatan: nilai_jenisPerawatan, durasiMenit: nilai_durasiMenit);
        final adaDiskon = bacaTeks('Apakah ada diskon? (ya/tidak): ');
        if (adaDiskon.toLowerCase() == 'ya') {
          final persen = bacaPersenDiskon();
          dataBaru.sethargadiskon = dataBaru.hargaDiskon(persen, dataBaru.getharga);
        }
        layanan.add(dataBaru);
        nomor++;
        print('Data berhasil ditambahkan.');
        break;

      default:
        print('Pilihan jenis data tidak tersedia.');
    }
  }

  void lihatData() {
    stdout.writeln('\n-- DAFTAR DATA --');
    if (layanan.isEmpty) {
      print('Data masih kosong.');
      return;
    }
    var urutan = 1;
    for (final element in layanan) {
      var keteranganDiskon = '';
      if (element is PerawatanRambut && element.gethargadiskon > 0) {
        keteranganDiskon = ' | Harga setelah diskon: Rp${element.gethargadiskon}';
      }
      print('${urutan}. ID: ${element.getid} | Jenis: ${element.jenis} | Nama: ${element.getnama} | Harga: Rp${element.getharga} | ${element.detail}${keteranganDiskon}');
      urutan++;
    }
  }

  void hapusData() {
    if (layanan.isEmpty) {
      print('Data masih kosong.');
      return;
    }
    lihatData();
    final idHapus = bacaInt('Masukkan ID yang ingin dihapus: ');
    var posisi = -1;
    for (var i = 0; i < layanan.length; i++) {
      if (layanan[i].getid == idHapus) {
        posisi = i;
        break;
      }
    }
    if (posisi == -1) {
      print('Data dengan ID tersebut tidak ditemukan.');
      return;
    }
    final konfirmasi = bacaTeks('Yakin menghapus ${layanan[posisi].getnama}? (ya/tidak): ');
    if (konfirmasi.toLowerCase() == 'ya') {
      layanan.removeAt(posisi);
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
