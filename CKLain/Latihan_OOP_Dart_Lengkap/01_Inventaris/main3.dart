import 'dart:io';

import 'barang.dart';
import 'barang_elektronik.dart';
import 'peralatan_kantor.dart';
import 'perlengkapan_rumah.dart';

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
  List<Barang> inventaris = [];
  int nomor = 1;

  void tampilmenu() {
    stdout.writeln('================================');
    stdout.writeln('       SISTEM INVENTARIS');
    stdout.writeln('================================');
    stdout.writeln('1. Tambah Barang');
    stdout.writeln('2. Lihat Barang');
    stdout.writeln('3. Hapus Barang');
    stdout.writeln('4. Keluar');
    stdout.writeln('================================');
  }

  String? pilihGudang() {
    stdout.writeln('\nPILIH GUDANG');
    stdout.writeln('1. Gudang Utama');
    stdout.writeln('2. Gudang Cabang A');
    stdout.writeln('3. Gudang Cabang B');
    final pilihan = bacaInt('Pilih gudang: ');
    switch (pilihan) {
      case 1:
        return 'Gudang Utama';
      case 2:
        return 'Gudang Cabang A';
      case 3:
        return 'Gudang Cabang B';
      default:
        print('Gudang tidak tersedia.');
        return null;
    }
  }

  void tambahBarang() {
    stdout.writeln('\n-- TAMBAH BARANG --');
    final gudang = pilihGudang();
    if (gudang == null) return;

    stdout.writeln('\nPILIH KATEGORI');
    stdout.writeln('1. Elektronik');
    stdout.writeln('2. Peralatan Kantor');
    stdout.writeln('3. Perlengkapan Rumah');
    final pilihan = bacaInt('Pilih kategori: ');

    final nama = bacaTeks('Nama barang: ');
    final harga = bacaDouble('Harga barang: ');
    if (harga < 0) {
      print('Harga tidak boleh negatif.');
      return;
    }
    final stok = bacaInt('Jumlah stok: ');
    if (stok < 0) {
      print('Stok tidak boleh negatif.');
      return;
    }

    Barang? barangBaru;
    switch (pilihan) {
      case 1:
        final merek = bacaTeks('Merek elektronik: ');
        final dataBaru = BarangElektronik(
          id: nomor, nama: nama, harga: harga, stok: stok,
          gudang: gudang, merek: merek,
        );
        final adaDiskon = bacaTeks('Apakah ada diskon? (ya/tidak): ');
        if (adaDiskon.toLowerCase() == 'ya') {
          final persen = bacaPersenDiskon();
          dataBaru.sethargadiskon = dataBaru.hargaDiskon(persen, dataBaru.getharga);
        }
        barangBaru = dataBaru;
        break;
      case 2:
        final jenis = bacaTeks('Jenis peralatan kantor: ');
        barangBaru = PeralatanKantor(
          id: nomor, nama: nama, harga: harga, stok: stok,
          gudang: gudang, jenis: jenis,
        );
        break;
      case 3:
        final bahan = bacaTeks('Bahan perlengkapan rumah: ');
        barangBaru = PerlengkapanRumah(
          id: nomor, nama: nama, harga: harga, stok: stok,
          gudang: gudang, bahan: bahan,
        );
        break;
      default:
        print('Kategori tidak tersedia.');
        return;
    }

    inventaris.add(barangBaru);
    nomor++;
    print('Barang berhasil ditambahkan ke $gudang.');
  }

  void tampilkanDetail(Barang element, int urutan) {
    var diskon = '';
    if (element is BarangElektronik && element.gethargadiskon > 0) {
      diskon = ' | Harga setelah diskon: Rp${element.gethargadiskon}';
    }
    print('$urutan. ID: ${element.getid} | ${element.getnama} | '
        'Kategori: ${element.jenis} | Harga: Rp${element.getharga} | '
        'Stok: ${element.getstok} | Gudang: ${element.getgudang} | '
        '${element.detail}$diskon');
  }

  void tampilkanSemua() {
    if (inventaris.isEmpty) {
      print('Inventaris masih kosong.');
      return;
    }
    var urutan = 1;
    for (final element in inventaris) {
      tampilkanDetail(element, urutan);
      urutan++;
    }
  }

  void lihatBarang() {
    if (inventaris.isEmpty) {
      print('Inventaris masih kosong.');
      return;
    }
    stdout.writeln('\n-- LIHAT BARANG --');
    stdout.writeln('1. Semua barang');
    stdout.writeln('2. Barang elektronik');
    stdout.writeln('3. Peralatan kantor');
    stdout.writeln('4. Perlengkapan rumah');
    stdout.writeln('5. Berdasarkan gudang');
    final pilihan = bacaInt('Pilih tampilan: ');

    String? gudangDipilih;
    if (pilihan == 5) {
      gudangDipilih = pilihGudang();
      if (gudangDipilih == null) return;
    } else if (pilihan < 1 || pilihan > 4) {
      print('Pilihan tidak tersedia.');
      return;
    }

    var urutan = 1;
    var ditemukan = false;
    for (final element in inventaris) {
      bool cocok = false;
      switch (pilihan) {
        case 1:
          cocok = true;
          break;
        case 2:
          cocok = element is BarangElektronik;
          break;
        case 3:
          cocok = element is PeralatanKantor;
          break;
        case 4:
          cocok = element is PerlengkapanRumah;
          break;
        case 5:
          cocok = element.getgudang == gudangDipilih;
          break;
      }
      if (cocok) {
        tampilkanDetail(element, urutan);
        urutan++;
        ditemukan = true;
      }
    }
    if (!ditemukan) print('Tidak ada barang yang sesuai dengan pilihan.');
  }

  void hapusBarang() {
    if (inventaris.isEmpty) {
      print('Inventaris masih kosong.');
      return;
    }
    tampilkanSemua();
    final idHapus = bacaInt('Masukkan ID barang yang ingin dihapus: ');
    var posisi = -1;
    for (var i = 0; i < inventaris.length; i++) {
      if (inventaris[i].getid == idHapus) {
        posisi = i;
        break;
      }
    }
    if (posisi == -1) {
      print('Barang tidak ditemukan.');
      return;
    }
    final konfirmasi = bacaTeks('Yakin menghapus ${inventaris[posisi].getnama}? (ya/tidak): ');
    if (konfirmasi.toLowerCase() == 'ya') {
      inventaris.removeAt(posisi);
      print('Barang berhasil dihapus.');
    } else {
      print('Penghapusan dibatalkan.');
    }
  }

  while (jalan) {
    tampilmenu();
    final pilihan = bacaInt('Pilih menu (1/2/3/4): ');
    switch (pilihan) {
      case 1:
        tambahBarang();
        break;
      case 2:
        lihatBarang();
        break;
      case 3:
        hapusBarang();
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
