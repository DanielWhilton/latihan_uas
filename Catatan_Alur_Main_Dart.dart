/*
==========================================================
        CATATAN ALUR PENGERJAAN MAIN DART
                  OOP DART UAS
==========================================================

TUJUAN:
File main.dart adalah titik awal program dijalankan.
File ini menghubungkan class dari file lain, membuat
objek, menyimpan data, dan mengatur menu program.

==========================================================
1. IMPORT LIBRARY DAN FILE CLASS
==========================================================

import 'dart:io';

import 'produk.dart';
import 'elektronik.dart';
import 'makanan.dart';

PENJELASAN:
- dart:io menyediakan stdin dan stdout untuk input/output.
- File class diimpor agar class dapat digunakan di main.dart.
- Sesuaikan nama file dengan file yang ada di project.

==========================================================
2. SIAPKAN LIST UNTUK MENYIMPAN OBJECT
==========================================================

List<Produk> daftarProduk = [];

PENJELASAN:
- List menyimpan banyak data.
- Produk adalah tipe object yang disimpan.
- [] berarti List dimulai dalam keadaan kosong.
- Object dari class turunan Produk juga dapat disimpan
  jika hubungan inheritance-nya sesuai.

==========================================================
3. BUAT FUNCTION INPUT
==========================================================

String input(String pesan) {
  stdout.write(pesan);
  return stdin.readLineSync() ?? '';
}

PENJELASAN:
- String adalah tipe nilai yang dikembalikan.
- pesan adalah parameter yang berisi teks pertanyaan.
- stdout.write() menampilkan teks tanpa pindah baris.
- stdin.readLineSync() membaca input pengguna.
- ?? '' memberi nilai string kosong jika hasilnya null.
- return mengirimkan hasil input kembali ke pemanggil.

CONTOH:
String nama = input('Masukkan nama: ');

==========================================================
4. BUAT FUNCTION UNTUK MENAMPILKAN MENU
==========================================================

void tampilMenu() {
  print('===== MENU UTAMA =====');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
  print('4. Keluar');
}

PENJELASAN:
- void berarti function tidak mengembalikan nilai.
- Function membuat kode menu bisa dipanggil berulang.
- Isi menu dapat disesuaikan dengan kebutuhan program.

==========================================================
5. BUAT FUNCTION TAMBAH DATA
==========================================================

Contoh alur (sesuaikan constructor class sebenarnya):

void tambahProduk() {
  String nama = input('Nama produk: ');

  // Buat object menggunakan constructor class.
  // Contoh jika constructor Produk menerima nama:
  // Produk produk = Produk(nama);

  // Simpan object ke dalam List:
  // daftarProduk.add(produk);

  print('Data berhasil ditambahkan!');
}

PENJELASAN:
1. Minta input dari pengguna.
2. Buat object dengan constructor yang sesuai.
3. Simpan object menggunakan daftarProduk.add(object).

Catatan: contoh di atas adalah pola. Parameter constructor
harus disesuaikan dengan definisi class pada project.

==========================================================
6. BUAT FUNCTION TAMPIL DATA
==========================================================

void tampilProduk() {
  if (daftarProduk.isEmpty) {
    print('Belum ada produk!');
    return;
  }

  for (var produk in daftarProduk) {
    produk.tampilkanInfo();
  }
}

PENJELASAN:
- isEmpty memeriksa apakah List kosong.
- return menghentikan function jika tidak ada data.
- for-in mengambil setiap object dari List.
- tampilkanInfo() adalah contoh method milik class Produk.
  Sesuaikan nama method dengan class yang digunakan.

==========================================================
7. BUAT FUNCTION HAPUS DATA
==========================================================

void hapusProduk() {
  if (daftarProduk.isEmpty) {
    print('Tidak ada produk untuk dihapus!');
    return;
  }

  tampilProduk();

  int nomor = int.parse(input('Masukkan nomor produk: '));
  int index = nomor - 1;

  if (index >= 0 && index < daftarProduk.length) {
    daftarProduk.removeAt(index);
    print('Produk berhasil dihapus!');
  } else {
    print('Nomor produk tidak valid!');
  }
}

PENJELASAN:
- length adalah jumlah data di dalam List.
- removeAt(index) menghapus data pada index tertentu.
- Index List dimulai dari 0, sedangkan nomor menu biasanya
  dimulai dari 1. Karena itu nomor dikurangi 1.
- Pemeriksaan if mencegah index di luar jangkauan.

==========================================================
8. BUAT FUNCTION main()
==========================================================

void main() {
  // Alur utama program ditulis di sini.
}

PENJELASAN:
main() adalah titik awal eksekusi aplikasi Dart.
Program mulai berjalan dari function ini.

==========================================================
9. GUNAKAN WHILE UNTUK MENGULANG MENU
==========================================================

void main() {
  while (true) {
    tampilMenu();

    String pilihan = input('Pilih menu: ');

    // Switch diletakkan di dalam while.
  }
}

PENJELASAN:
- while (true) mengulang blok kode terus-menerus.
- Menu akan tampil lagi setelah satu proses selesai.
- Perulangan berhenti ketika digunakan break atau return.

==========================================================
10. GUNAKAN SWITCH-CASE UNTUK PILIHAN MENU
==========================================================

void main() {
  while (true) {
    tampilMenu();

    String pilihan = input('Pilih menu: ');

    switch (pilihan) {
      case '1':
        tambahProduk();
        break;

      case '2':
        tampilProduk();
        break;

      case '3':
        hapusProduk();
        break;

      case '4':
        print('Program selesai!');
        return;

      default:
        print('Pilihan tidak tersedia!');
    }
  }
}

PENJELASAN:
- switch memeriksa nilai pilihan.
- case menentukan tindakan untuk setiap pilihan.
- break mengakhiri case dan kembali ke perulangan.
- default dijalankan jika pilihan tidak cocok.
- return mengakhiri function main() sehingga program selesai.

PENTING:
Switch harus berada di dalam while jika menu ingin
ditampilkan kembali setelah sebuah proses selesai.

==========================================================
11. HUBUNGAN MAIN DART DENGAN KONSEP OOP
==========================================================

ABSTRACT CLASS
    |
    v
INHERITANCE (extends)
    |
    v
MIXIN (with)
    |
    v
CONSTRUCTOR
    |
    v
MEMBUAT OBJECT
    |
    v
LIST MENYIMPAN OBJECT
    |
    v
FUNCTION MENGOLAH OBJECT
    |
    v
SWITCH MENJALANKAN MENU

PENJELASAN:
1. Abstract class: menjadi kerangka atau dasar class.
2. Inheritance: class anak mewarisi anggota class induk.
3. Mixin: menambahkan kemampuan ke class menggunakan with.
4. Constructor: menginisialisasi object saat dibuat.
5. Object: instance dari sebuah class.
6. List: menyimpan kumpulan object.
7. Function: memisahkan proses agar kode terstruktur.
8. Switch: memilih proses berdasarkan input pengguna.

==========================================================
12. URUTAN PENGERJAAN MAIN DART
==========================================================

1. Import library dan file class.
2. Siapkan List untuk menyimpan object.
3. Buat function input.
4. Buat function tampil menu.
5. Buat function tambah data.
6. Buat function tampil data.
7. Buat function hapus atau proses lainnya.
8. Buat function main().
9. Tambahkan while untuk mengulang menu.
10. Tambahkan switch-case di dalam while.
11. Hubungkan setiap case dengan function.
12. Jalankan dan uji setiap pilihan.

==========================================================
13. KESALAHAN YANG SERING TERJADI
==========================================================

1. Method tidak ditemukan:
   Periksa ejaan nama method dan apakah method sudah dibuat.

2. Tipe data tidak sesuai:
   Pastikan tipe object sesuai dengan tipe List.

3. Menu tidak muncul kembali:
   Pastikan switch berada di dalam while.

4. Salah memakai input/output:
   Gunakan stdout.write() dan stdin.readLineSync().
   Penulisan yang benar adalah write, bukan writeIn/writein.

5. Index di luar jangkauan:
   Pastikan index >= 0 dan index < daftarProduk.length.

6. Constructor error:
   Cocokkan jumlah dan tipe parameter dengan constructor class.

7. Import error:
   Periksa nama file, huruf besar-kecil, dan lokasi file.

==========================================================
14. MENJALANKAN PROGRAM
==========================================================

Di terminal, arahkan ke folder project lalu jalankan:

dart run main.dart

Pastikan:
- Semua file berada di lokasi yang benar.
- Nama file import sesuai.
- Constructor dan method dipanggil dengan benar.
- Setiap menu sudah diuji.

==========================================================
KESIMPULAN
==========================================================

Alur berpikir saat membuat main.dart:

IMPORT
  -> SIAPKAN LIST
  -> BUAT FUNCTION
  -> BUAT MAIN
  -> WHILE
  -> TAMPILKAN MENU
  -> SWITCH-CASE
  -> PANGGIL FUNCTION
  -> PROSES OBJECT
  -> KEMBALI KE MENU

Prinsip penting:
Jangan menumpuk seluruh kode di dalam main().
Pisahkan setiap proses ke dalam function agar program
lebih mudah dibaca, diperbaiki, dan dikembangkan.

Catatan ini merupakan panduan alur umum, bukan salinan
persis source code main3.dart sebelumnya. Sesuaikan nama
class, constructor, atribut, dan method dengan project UAS.

==========================================================
                  END OF NOTES
==========================================================
*/
