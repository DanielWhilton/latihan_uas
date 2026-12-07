// ============================================================================
// CATATAN OOP DART - UAS
// Studi kasus: Supermarket Apa Adanya
// Topik: Abstract Class, Inheritance, Mixin, Constructor, Getter/Setter,
//        List, Polymorphism, Function, Loop, Switch, dan main()
// ============================================================================
//
// PETUNJUK
// - File ini adalah CATATAN, bukan program utama yang harus dijalankan.
// - Semua contoh kode berada di dalam komentar agar file tetap valid sebagai
//   file .dart dan bisa disimpan di GitHub.
// - Pada soal UAS, class pendukung sudah disediakan. Fokus utama pengerjaan
//   berada pada file main3.dart (atau main.dart jika itu nama yang diminta).
// - Sesuaikan nama class, constructor, getter, setter, dan method dengan file
//   pendukung yang diberikan dosen.
//
// DAFTAR ISI
// 1. Gambaran OOP
// 2. Class dan Object
// 3. Abstract Class
// 4. Inheritance (extends)
// 5. Constructor dan super
// 6. Getter dan Setter
// 7. Mixin (with)
// 8. List
// 9. Polymorphism dan operator is
// 10. Function
// 11. Input dan Output
// 12. While dan Switch-Case
// 13. Alur file main3.dart
// 14. Contoh susunan main3.dart
// 15. Kesalahan umum
// 16. Checklist belajar UAS
//
// ============================================================================
// 1. GAMBARAN OOP
// ============================================================================
//
// ARTI:
// OOP (Object-Oriented Programming) adalah cara membuat program dengan
// mengelompokkan data dan fungsi ke dalam class dan object.
//
// FUNGSI / MANFAAT:
// - Kode lebih terstruktur.
// - Data dan perilaku yang berhubungan dikelompokkan.
// - Class dapat digunakan kembali.
// - Class turunan dapat memakai atribut dan method class induk.
//
// KONSEP YANG PERLU DIINGAT:
// - Class          : cetak biru / rancangan object.
// - Object         : hasil nyata dari sebuah class.
// - Attribute      : data atau karakteristik milik class/object.
// - Method         : fungsi yang dimiliki class.
// - Inheritance    : pewarisan dari class induk ke class turunan.
// - Encapsulation  : membatasi akses langsung ke data.
// - Polymorphism   : satu tipe induk dapat merujuk ke berbagai object turunan.
// - Mixin          : menambahkan kemampuan ke class.
//
// Contoh gambaran kasus:
// Produk adalah class induk.
// Produksususteril dan Produksusuuht adalah class turunannya.
// Keduanya sama-sama memiliki ID, nama, dan harga, tetapi memiliki data khusus
// yang berbeda: kemasan untuk susu steril dan rasa untuk susu UHT.
//
// ============================================================================
// 2. CLASS DAN OBJECT
// ============================================================================
//
// ARTI CLASS:
// Class adalah rancangan untuk membuat object. Class menentukan atribut dan
// method yang dimiliki object.
//
// ARTI OBJECT:
// Object adalah hasil pembuatan dari class.
//
// CONTOH SEDERHANA:
//
// class Mahasiswa {
//   String nama;
//   int umur;
//
//   Mahasiswa(this.nama, this.umur);
//
//   void perkenalan() {
//     print('Nama saya $nama, umur $umur tahun');
//   }
// }
//
// void main() {
//   // mahasiswa1 adalah object dari class Mahasiswa.
//   var mahasiswa1 = Mahasiswa('Andi', 20);
//
//   mahasiswa1.perkenalan();
// }
//
// PENJELASAN:
// - Mahasiswa adalah nama class.
// - nama dan umur adalah attribute.
// - perkenalan() adalah method.
// - Mahasiswa('Andi', 20) membuat object.
// - mahasiswa1 adalah variabel yang menyimpan object tersebut.
//
// HUBUNGAN DENGAN SOAL:
// Object produk dibuat dari class konkret:
// var barang = Produksususteril(...);
// var barang = Produksusuuht(...);
//
// Produk tidak dibuat menjadi object secara langsung karena Produk adalah
// abstract class.
//
// ============================================================================
// 3. ABSTRACT CLASS
// ============================================================================
//
// ARTI:
// Abstract Class adalah class abstrak yang digunakan sebagai kerangka atau
// class induk. Class abstract tidak dapat dibuat menjadi object secara langsung.
//
// FUNGSI:
// - Menjadi dasar bagi class turunan.
// - Menyediakan atribut dan perilaku umum.
// - Membantu membuat struktur class yang konsisten.
//
// CONTOH SESUAI STUDI KASUS (produk.dart):
//
// abstract class Produk {
//   int? _id;
//   String? _nama;
//   double? _harga;
//
//   Produk({id, nama, berat, harga}) {
//     _id = id;
//     _nama = nama;
//     _harga = harga;
//   }
//
//   get getnama => _nama;
//   get getid => _id;
//   get getharga => _harga;
//
//   set setnama(nama) => _nama = nama;
//   set setid(id) => _id = id;
//   set setharga(harga) => _harga = harga;
// }
//
// PENJELASAN:
// - abstract class Produk: membuat class abstrak bernama Produk.
// - int? _id: atribut ID bertipe int dan boleh null.
// - String? _nama: atribut nama bertipe String dan boleh null.
// - double? _harga: atribut harga bertipe double dan boleh null.
// - Tanda _ di awal nama menunjukkan anggota private pada library Dart.
// - Constructor Produk(...) mengisi nilai awal atribut.
// - get getnama / get getid / get getharga adalah getter.
// - set setnama / set setid / set setharga adalah setter.
//
// KENAPA ABSTRACT CLASS DIGUNAKAN?
// Karena semua produk mempunyai data umum yang sama, yaitu ID, nama, dan harga.
// Data umum tersebut diletakkan pada Produk agar tidak perlu ditulis ulang pada
// setiap class produk.
//
// CONTOH YANG TIDAK BOLEH:
//
// var barang = Produk();
//
// Alasannya: Produk adalah abstract class sehingga tidak dapat dibuat menjadi
// object secara langsung.
//
// CATATAN PENTING:
// Dalam file sumber soal, constructor Produk memiliki parameter bernama
// id, nama, berat, dan harga. Parameter berat tercantum tetapi tidak digunakan
// untuk mengisi atribut pada implementasi tersebut. Jangan mengubah file
// pendukung jika instruksi UAS meminta hanya mengerjakan file utama.
//
// ============================================================================
// 4. INHERITANCE (EXTENDS)
// ============================================================================
//
// ARTI:
// Inheritance adalah pewarisan. Class turunan dapat mewarisi atribut dan
// method yang dimiliki class induk.
//
// FUNGSI:
// - Menggunakan kembali kode dari class induk.
// - Menghindari penulisan atribut umum berulang kali.
// - Membuat hubungan antara class yang masih satu kategori.
//
// KATA KUNCI:
// extends = mewarisi class lain.
//
// CONTOH CLASS SUSU STERIL:
//
// import 'produk.dart';
// import 'diskon.dart';
//
// class Produksususteril extends Produk with Diskon {
//   String? _kemasan;
//
//   Produksususteril({super.id, super.nama, super.harga, kemasan}) {
//     _kemasan = kemasan;
//   }
//
//   get getkemasan => _kemasan;
//   set setkemasan(kemasan) => _kemasan = kemasan;
// }
//
// CONTOH CLASS SUSU UHT:
//
// import 'produk.dart';
//
// class Produksusuuht extends Produk {
//   String? _rasa;
//
//   Produksusuuht({super.id, super.nama, super.harga, rasa}) {
//     _rasa = rasa;
//   }
//
//   get getrasa => _rasa;
//   set setrasa(rasa) => _rasa = rasa;
// }
//
// PENJELASAN:
// - Produksususteril adalah class turunan dari Produk.
// - Produksusuuht adalah class turunan dari Produk.
// - Keduanya mewarisi data umum ID, nama, dan harga.
// - _kemasan adalah atribut khusus Susu Steril.
// - _rasa adalah atribut khusus Susu UHT.
// - Susu Steril juga menggunakan mixin Diskon.
// - Susu UHT pada soal ini tidak menggunakan mixin Diskon.
//
// ILUSTRASI:
//
//             Produk (abstract)
//                 |
//          +------+-------+
//          |              |
//    Susu Steril        Susu UHT
//    + Diskon           tanpa Diskon
//    + kemasan          + rasa
//
// ============================================================================
// 5. CONSTRUCTOR DAN SUPER
// ============================================================================
//
// ARTI CONSTRUCTOR:
// Constructor adalah bagian khusus dalam class yang dijalankan saat object
// dibuat. Biasanya constructor digunakan untuk memberikan nilai awal.
//
// CONTOH:
//
// class ProdukContoh {
//   String nama;
//
//   ProdukContoh(this.nama);
// }
//
// var barang = ProdukContoh('Susu');
//
// ARTI super:
// super digunakan untuk mengakses constructor atau anggota milik class induk.
// Dalam contoh soal, super.id, super.nama, dan super.harga meneruskan parameter
// bernama ke constructor Produk.
//
// CONTOH SESUAI SOAL:
//
// Produksususteril({
//   super.id,
//   super.nama,
//   super.harga,
//   kemasan,
// }) {
//   _kemasan = kemasan;
// }
//
// MAKSUDNYA:
// - id, nama, dan harga diteruskan ke constructor Produk.
// - kemasan digunakan untuk mengisi atribut khusus milik Susu Steril.
//
// MEMBUAT OBJECT SUSU STERIL:
//
// var produkbaru = Produksususteril(
//   id: nomor,
//   nama: inputnama,
//   harga: inputharga,
//   kemasan: kemasan,
// );
//
// MEMBUAT OBJECT SUSU UHT:
//
// var produkbaru = Produksusuuht(
//   id: nomor,
//   nama: inputnama,
//   harga: inputharga,
//   rasa: inputrasa,
// );
//
// PENTING:
// Nama parameter harus sesuai dengan constructor class. Jika constructor
// menerima parameter kemasan, jangan menulis kemasanproduk atau namaKemasan.
//
// ============================================================================
// 6. GETTER DAN SETTER
// ============================================================================
//
// GETTER - ARTI:
// Getter adalah cara untuk membaca atau mengambil nilai atribut.
//
// SETTER - ARTI:
// Setter adalah cara untuk mengubah atau mengisi nilai atribut.
//
// FUNGSI:
// Getter dan setter membantu mengatur akses ke atribut, terutama atribut
// private yang tidak dibaca atau diubah secara langsung dari file lain.
//
// CONTOH:
//
// class Pengguna {
//   String? _nama;
//
//   get getnama => _nama;
//   set setnama(nama) => _nama = nama;
// }
//
// void main() {
//   var user = Pengguna();
//
//   // Mengisi nilai dengan setter.
//   user.setnama = 'Budi';
//
//   // Mengambil nilai dengan getter.
//   print(user.getnama);
// }
//
// GETTER/SETTER DALAM SOAL:
//
// Getter umum dari Produk:
// produk.getid
// produk.getnama
// produk.getharga
//
// Setter umum dari Produk:
// produk.setid = 1;
// produk.setnama = 'Susu Baru';
// produk.setharga = 15000;
//
// Getter khusus Susu Steril:
// produk.getkemasan
//
// Setter khusus Susu Steril:
// produk.setkemasan = 'Kaleng';
//
// Getter khusus Susu UHT:
// produk.getrasa
//
// Setter khusus Susu UHT:
// produk.setrasa = 'Cokelat';
//
// Getter harga diskon dari mixin:
// produk.gethargadiskon
//
// Setter harga diskon dari mixin:
// produk.sethargadiskon = 18000;
//
// PERBEDAAN PENTING:
// Getter pada contoh ini dipanggil tanpa tanda kurung:
// produk.getnama
//
// Bukan:
// produk.getnama()
//
// Setter menggunakan tanda sama dengan:
// produk.setnama = 'Susu Baru';
//
// Bukan:
// produk.setnama('Susu Baru');
//
// ============================================================================
// 7. MIXIN (WITH)
// ============================================================================
//
// ARTI:
// Mixin adalah kumpulan kemampuan atau method yang dapat ditambahkan ke class
// lain menggunakan kata kunci with.
//
// FUNGSI:
// - Menambahkan kemampuan tanpa membuat hubungan pewarisan class induk baru.
// - Membagikan method yang dapat digunakan oleh class tertentu.
// - Mengurangi duplikasi kode.
//
// CONTOH MIXIN DARI diskon.dart:
//
// mixin Diskon {
//   double? _hargadiskon = 0;
//
//   double hargaDiskon(int persen, double harga) {
//     var hargadiskon = harga - (harga * persen / 100);
//     return hargadiskon;
//   }
//
//   get gethargadiskon => _hargadiskon;
//   set sethargadiskon(hargadiskon) => _hargadiskon = hargadiskon;
// }
//
// CARA MENGGUNAKAN MIXIN:
//
// class Produksususteril extends Produk with Diskon {
//   // Isi class...
// }
//
// PENJELASAN:
// - mixin Diskon membuat kemampuan diskon.
// - with Diskon memasukkan kemampuan tersebut ke class Susu Steril.
// - hargaDiskon() menghitung harga setelah diskon.
// - gethargadiskon membaca hasil diskon.
// - sethargadiskon menyimpan hasil diskon.
//
// RUMUS:
//
// Harga Diskon = Harga Awal - (Harga Awal x Persen Diskon / 100)
//
// CONTOH PERHITUNGAN:
// Harga awal  = Rp20.000
// Diskon      = 10%
// Potongan    = 20.000 x 10 / 100 = 2.000
// Harga akhir = 20.000 - 2.000 = Rp18.000
//
// CONTOH PENGGUNAAN:
//
// var produkbaru = Produksususteril(
//   id: 1,
//   nama: 'Susu Steril',
//   harga: 20000.0,
//   kemasan: 'Kaleng',
// );
//
// var persen = 10;
//
// if (persen > 0) {
//   produkbaru.sethargadiskon = produkbaru.hargaDiskon(
//     persen,
//     produkbaru.getharga,
//   );
// }
//
// print(produkbaru.gethargadiskon);
//
// PERLU DIINGAT:
// Pada struktur soal, hanya Produksususteril yang memakai with Diskon.
// Jangan memanggil hargaDiskon() atau gethargadiskon dari object
// Produksusuuht karena class tersebut tidak memasang mixin Diskon.
//
// ============================================================================
// 8. LIST
// ============================================================================
//
// ARTI:
// List adalah struktur data untuk menyimpan banyak nilai dalam satu variabel.
// Setiap data di dalam List memiliki posisi yang disebut index. Index dimulai
// dari angka 0.
//
// FUNGSI DALAM SOAL:
// Menyimpan seluruh object produk yang ditambahkan pengguna.
//
// CONTOH LIST BIASA:
//
// List<String> nama = ['Andi', 'Budi'];
// nama.add('Citra');
//
// print(nama[0]);       // Andi
// print(nama.length);   // Jumlah data
//
// LIST PRODUK:
//
// List<Produk> katalog = [];
//
// PENJELASAN:
// - List<Produk> berarti List yang menampung object bertipe Produk atau object
//   dari class turunannya.
// - katalog adalah nama variabel List.
// - [] berarti List dimulai dalam keadaan kosong.
//
// METHOD / PROPERTY LIST YANG SERING DIGUNAKAN:
//
// katalog.add(object);   // Menambahkan object ke List.
// katalog.length;        // Mengambil jumlah data.
// katalog.isEmpty;       // Memeriksa apakah List kosong.
// katalog[i];            // Mengambil data pada index ke-i.
// katalog.removeAt(i);   // Menghapus data berdasarkan index.
//
// CONTOH:
//
// List<Produk> katalog = [];
// katalog.add(produkbaru);
//
// if (katalog.isEmpty) {
//   print('Belum ada produk');
// } else {
//   print('Jumlah produk: ${katalog.length}');
// }
//
// ============================================================================
// 9. POLYMORPHISM DAN OPERATOR IS
// ============================================================================
//
// ARTI POLYMORPHISM:
// Polymorphism berarti satu tipe umum dapat digunakan untuk merujuk pada object
// dari beberapa class turunan.
//
// CONTOH DALAM SOAL:
//
// List<Produk> katalog = [];
//
// katalog.add(
//   Produksususteril(
//     id: 1,
//     nama: 'Susu Steril',
//     harga: 20000.0,
//     kemasan: 'Kaleng',
//   ),
// );
//
// katalog.add(
//   Produksusuuht(
//     id: 2,
//     nama: 'Susu UHT',
//     harga: 15000.0,
//     rasa: 'Cokelat',
//   ),
// );
//
// PENJELASAN:
// List bertipe Produk dapat menyimpan object Produksususteril dan
// Produksusuuht karena kedua class tersebut mewarisi Produk.
//
// OPERATOR is:
// Operator is digunakan untuk memeriksa tipe object saat program berjalan.
//
// CONTOH:
//
// for (var element in katalog) {
//   if (element is Produksususteril) {
//     print(element.getkemasan);
//   } else if (element is Produksusuuht) {
//     print(element.getrasa);
//   }
// }
//
// MENGAPA PERLU is?
// Karena setiap jenis produk mempunyai atribut khusus yang berbeda.
// - Susu Steril mempunyai kemasan.
// - Susu UHT mempunyai rasa.
// Dengan is, program mengetahui atribut khusus mana yang boleh diakses.
//
// ============================================================================
// 10. FUNCTION
// ============================================================================
//
// ARTI:
// Function adalah kumpulan perintah yang diberi nama dan dapat dipanggil
// ketika dibutuhkan.
//
// FUNGSI:
// - Memisahkan program menjadi bagian-bagian kecil.
// - Membuat kode lebih mudah dibaca.
// - Menghindari penulisan perintah yang sama berulang kali.
//
// CONTOH FUNCTION TANPA RETURN:
//
// void tampilmenu() {
//   print('1. Tambah Produk');
//   print('2. Lihat Produk');
//   print('3. Hapus Produk');
// }
//
// CONTOH FUNCTION DENGAN PARAMETER DAN RETURN:
//
// String buatSalam(String nama) {
//   return 'Halo, $nama';
// }
//
// void main() {
//   var pesan = buatSalam('Rani');
//   print(pesan);
// }
//
// PENJELASAN:
// - void berarti function tidak mengembalikan nilai.
// - String berarti function mengembalikan nilai berupa teks.
// - Parameter adalah nilai yang diterima function.
// - return mengirim hasil kembali ke bagian pemanggil.
//
// FUNCTION UTAMA DALAM SOAL:
//
// tampilmenu()    -> menampilkan menu utama.
// tambahproduk() -> menerima input dan menambahkan produk.
// lihatproduk()  -> menampilkan seluruh produk.
// hapusproduk()  -> mencari dan menghapus produk.
//
// ============================================================================
// 11. INPUT DAN OUTPUT
// ============================================================================
//
// IMPORT:
//
// import 'dart:io';
//
// OUTPUT:
//
// print('Halo');                 // Tampil dan pindah baris.
// stdout.write('Nama: ');        // Tampil tanpa pindah baris.
// stdout.writeln('Menu');        // Tampil dan pindah baris.
//
// INPUT:
//
// var nama = stdin.readLineSync();
//
// stdin.readLineSync() membaca input pengguna dari terminal.
// Hasilnya berupa String? sehingga bisa saja null.
//
// KONVERSI TIPE DATA:
//
// int.parse(teks);        // String menjadi int.
// double.parse(teks);     // String menjadi double.
//
// VERSI LEBIH AMAN:
//
// int.tryParse(teks);       // int jika valid, null jika tidak valid.
// double.tryParse(teks);    // double jika valid, null jika tidak valid.
//
// CONTOH:
//
// stdout.write('Masukkan harga: ');
// var harga = double.parse(stdin.readLineSync()!);
//
// CATATAN:
// Tanda ! menyatakan bahwa programmer menganggap nilai tidak null.
// parse() dapat menghasilkan FormatException jika input bukan angka.
//
// Contoh input yang lebih aman:
//
// stdout.write('Masukkan harga: ');
// var harga = double.tryParse(stdin.readLineSync() ?? '');
//
// if (harga == null) {
//   print('Harga harus berupa angka');
//   return;
// }
//
// KESALAHAN YANG PERLU DIHINDARI:
// Method yang benar adalah stdout.writeln().
// Bukan stdout.writeIn() atau stdout.writein().
//
// ============================================================================
// 12. WHILE LOOP DAN SWITCH-CASE
// ============================================================================
//
// WHILE - ARTI:
// while adalah perulangan yang menjalankan blok kode selama kondisi bernilai
// true.
//
// FUNGSI DALAM SOAL:
// Menampilkan menu berulang kali setelah pengguna selesai memilih fitur.
//
// CONTOH:
//
// bool jalan = true;
//
// while (jalan == true) {
//   print('Menu ditampilkan');
// }
//
// SWITCH-CASE - ARTI:
// switch memeriksa sebuah nilai dan menjalankan case yang sesuai.
//
// FUNGSI DALAM SOAL:
// Menjalankan fitur berdasarkan pilihan menu pengguna.
//
// CONTOH:
//
// var pilihan = 1;
//
// switch (pilihan) {
//   case 1:
//     print('Tambah Produk');
//     break;
//   case 2:
//     print('Lihat Produk');
//     break;
//   case 3:
//     print('Hapus Produk');
//     break;
//   default:
//     print('Pilihan tidak tersedia');
// }
//
// PENJELASAN:
// - case 1, case 2, case 3 adalah pilihan yang diperiksa.
// - break menghentikan case yang sedang dijalankan.
// - default dijalankan jika tidak ada case yang cocok.
//
// HUBUNGAN WHILE DAN SWITCH:
//
// while (jalan == true) {
//   tampilmenu();
//
//   stdout.write('Pilih Menu (1/2/3): ');
//   var pilihan = int.parse(stdin.readLineSync()!);
//
//   switch (pilihan) {
//     case 1:
//       tambahproduk();
//       break;
//     case 2:
//       lihatproduk();
//       break;
//     case 3:
//       hapusproduk();
//       break;
//     default:
//       print('Pilihan tidak tersedia');
//   }
// }
//
// Pada kisi-kisi ini menu utama berisi tiga pilihan: Tambah Produk, Lihat
// Produk, dan Hapus Produk. Jika tidak ada menu Keluar, perulangan berjalan
// terus dan dapat dihentikan dari terminal dengan Ctrl+C.
//
// ============================================================================
// 13. ALUR FILE MAIN3.DART
// ============================================================================
//
// FILE YANG TERLIBAT:
//
// main3.dart
//   -> file utama: menu, input, tambah, lihat, hapus.
//
// produk.dart
//   -> abstract class Produk: atribut umum ID, nama, harga.
//
// produksususteril.dart
//   -> class Produksususteril extends Produk with Diskon.
//   -> atribut khusus: kemasan.
//
// produksusuuht.dart
//   -> class Produksusuuht extends Produk.
//   -> atribut khusus: rasa.
//
// diskon.dart
//   -> mixin Diskon: menghitung dan menyimpan harga diskon.
//
// IMPORT PADA FILE UTAMA:
//
// import 'dart:io';
// import 'produk.dart';
// import 'produksususteril.dart';
// import 'produksusuuht.dart';
//
// File diskon.dart tidak harus di-import langsung oleh main3.dart karena mixin
// Diskon sudah dipakai oleh class Produksususteril.
//
// VARIABEL UTAMA:
//
// List<Produk> katalog = [];
// int nomor = 1;
//
// katalog menyimpan semua produk.
// nomor menyimpan ID otomatis untuk produk berikutnya.
//
// MENU UTAMA:
//
// 1. Tambah Produk
// 2. Lihat Produk
// 3. Hapus Produk
//
// ALUR TAMBAH PRODUK:
//
// Pilih menu 1
//   -> tampilkan submenu jenis produk
//   -> pilih Susu Steril atau Susu UHT
//   -> minta input sesuai jenis
//   -> buat object
//   -> masukkan object ke katalog dengan katalog.add()
//   -> naikkan nomor ID setelah berhasil.
//
// ALUR TAMBAH SUSU STERIL:
//
// Input nama
//   -> input harga
//   -> pilih kemasan (1 = Kaca, 2 = Kaleng)
//   -> tanya apakah ada diskon
//   -> jika ya, minta persentase diskon
//   -> buat object Produksususteril
//   -> hitung dan simpan harga diskon jika persentase > 0
//   -> katalog.add(produkbaru)
//   -> nomor++
//
// ALUR TAMBAH SUSU UHT:
//
// Input nama
//   -> input harga
//   -> input rasa
//   -> buat object Produksusuuht
//   -> katalog.add(produkbaru)
//   -> nomor++
//
// ALUR LIHAT PRODUK:
//
// Periksa apakah katalog kosong.
// Jika kosong, tampilkan pesan belum ada produk.
// Jika ada data:
//   -> lakukan perulangan untuk setiap element dalam katalog
//   -> tampilkan ID, nama, dan harga
//   -> periksa tipe dengan is
//   -> jika Susu Steril, tampilkan kemasan dan harga diskon bila ada
//   -> jika Susu UHT, tampilkan rasa.
//
// ALUR HAPUS PRODUK:
//
// Periksa apakah katalog kosong.
// Jika kosong, tampilkan pesan.
// Jika ada:
//   -> tampilkan daftar produk dan ID
//   -> minta ID produk yang ingin dihapus
//   -> cari index produk dengan ID tersebut
//   -> jika tidak ditemukan, tampilkan pesan
//   -> jika ditemukan, minta konfirmasi
//   -> jika pengguna setuju, hapus dengan removeAt(index)
//   -> jika tidak setuju, batalkan penghapusan.
//
// ============================================================================
// 14. CONTOH SUSUNAN FILE MAIN3.DART
// ============================================================================
//
// CATATAN:
// Contoh berikut adalah kerangka belajar yang menggabungkan konsep-konsep di
// atas. Cocokkan nama getter, setter, dan constructor dengan file class
// pendukung yang diberikan. Contoh ini menggunakan nama API yang tercantum
// pada panduan kisi-kisi.
//
// import 'dart:io';
// import 'produk.dart';
// import 'produksususteril.dart';
// import 'produksusuuht.dart';
//
// void main() {
//   List<Produk> katalog = [];
//   int nomor = 1;
//
//   void tampilmenu() {
//     print('\\n=== SUPERMARKET APA ADANYA ===');
//     print('1. Tambah Produk');
//     print('2. Lihat Produk');
//     print('3. Hapus Produk');
//   }
//
//   void tambahproduk() {
//     print('\\n=== TAMBAH PRODUK ===');
//     print('1. Produk Susu Steril');
//     print('2. Produk Susu UHT');
//     stdout.write('Pilih Produk (1/2): ');
//
//     var jenis = int.tryParse(stdin.readLineSync() ?? '');
//
//     switch (jenis) {
//       case 1:
//         stdout.write('Nama Produk Susu Steril: ');
//         var inputnama = stdin.readLineSync() ?? '';
//
//         stdout.write('Harga Produk Susu Steril: ');
//         var inputharga = double.tryParse(stdin.readLineSync() ?? '');
//
//         if (inputharga == null) {
//           print('Harga harus berupa angka.');
//           return;
//         }
//
//         stdout.write('Kemasan (1. Kaca / 2. Kaleng): ');
//         var inputkemasan = int.tryParse(stdin.readLineSync() ?? '');
//
//         var kemasan = '';
//         if (inputkemasan == 1) {
//           kemasan = 'Kaca';
//         } else if (inputkemasan == 2) {
//           kemasan = 'Kaleng';
//         }
//
//         stdout.write('Apakah ada Diskon (ya/tidak): ');
//         var verifdiskon = (stdin.readLineSync() ?? '').toLowerCase();
//
//         var inputdiskon = 0;
//         if (verifdiskon == 'ya') {
//           stdout.write('Berapa persen diskon? (tanpa %): ');
//           inputdiskon = int.tryParse(stdin.readLineSync() ?? '') ?? -1;
//
//           if (inputdiskon < 0 || inputdiskon > 100) {
//             print('Persentase diskon harus 0 sampai 100.');
//             return;
//           }
//         }
//
//         var produkbaru = Produksususteril(
//           id: nomor,
//           nama: inputnama,
//           harga: inputharga,
//           kemasan: kemasan,
//         );
//
//         if (inputdiskon > 0) {
//           produkbaru.sethargadiskon = produkbaru.hargaDiskon(
//             inputdiskon,
//             produkbaru.getharga,
//           );
//         }
//
//         katalog.add(produkbaru);
//         nomor++;
//         print('Produk Susu Steril berhasil ditambahkan.');
//         break;
//
//       case 2:
//         stdout.write('Nama Produk Susu UHT: ');
//         var inputnama = stdin.readLineSync() ?? '';
//
//         stdout.write('Harga Produk Susu UHT: ');
//         var inputharga = double.tryParse(stdin.readLineSync() ?? '');
//
//         if (inputharga == null) {
//           print('Harga harus berupa angka.');
//           return;
//         }
//
//         stdout.write('Rasa Produk Susu UHT: ');
//         var inputrasa = stdin.readLineSync() ?? '';
//
//         var produkbaru = Produksusuuht(
//           id: nomor,
//           nama: inputnama,
//           harga: inputharga,
//           rasa: inputrasa,
//         );
//
//         katalog.add(produkbaru);
//         nomor++;
//         print('Produk Susu UHT berhasil ditambahkan.');
//         break;
//
//       default:
//         print('Pilihan produk tidak tersedia.');
//     }
//   }
//
//   void lihatproduk() {
//     print('\\n=== DAFTAR PRODUK ===');
//
//     if (katalog.isEmpty) {
//       print('Belum ada produk.');
//       return;
//     }
//
//     for (var element in katalog) {
//       print('ID    : ${element.getid}');
//       print('Nama  : ${element.getnama}');
//       print('Harga : Rp${element.getharga}');
//
//       if (element is Produksususteril) {
//         print('Jenis   : Susu Steril');
//         print('Kemasan : ${element.getkemasan}');
//
//         if (element.gethargadiskon != 0 &&
//             element.gethargadiskon != null) {
//           print('Harga setelah diskon: Rp${element.gethargadiskon}');
//         }
//       } else if (element is Produksusuuht) {
//         print('Jenis : Susu UHT');
//         print('Rasa  : ${element.getrasa}');
//       }
//
//       print('-------------------------');
//     }
//   }
//
//   void hapusproduk() {
//     print('\\n=== HAPUS PRODUK ===');
//
//     if (katalog.isEmpty) {
//       print('Belum ada produk yang dapat dihapus.');
//       return;
//     }
//
//     for (var element in katalog) {
//       print('ID: ${element.getid} | Nama: ${element.getnama}');
//     }
//
//     stdout.write('Masukkan ID produk yang ingin dihapus: ');
//     var idHapus = int.tryParse(stdin.readLineSync() ?? '');
//
//     if (idHapus == null) {
//       print('ID harus berupa angka.');
//       return;
//     }
//
//     var indexHapus = katalog.indexWhere(
//       (element) => element.getid == idHapus,
//     );
//
//     if (indexHapus == -1) {
//       print('Produk dengan ID tersebut tidak ditemukan.');
//       return;
//     }
//
//     stdout.write('Yakin ingin menghapus produk ini? (ya/tidak): ');
//     var konfirmasi = (stdin.readLineSync() ?? '').toLowerCase();
//
//     if (konfirmasi == 'ya') {
//       katalog.removeAt(indexHapus);
//       print('Produk berhasil dihapus.');
//     } else {
//       print('Penghapusan dibatalkan.');
//     }
//   }
//
//   bool jalan = true;
//
//   while (jalan == true) {
//     tampilmenu();
//
//     stdout.write('Pilih Menu (1/2/3): ');
//     var pilihan = int.tryParse(stdin.readLineSync() ?? '');
//
//     if (pilihan == null) {
//       print('Masukkan pilihan berupa angka.');
//       continue;
//     }
//
//     switch (pilihan) {
//       case 1:
//         tambahproduk();
//         break;
//       case 2:
//         lihatproduk();
//         break;
//       case 3:
//         hapusproduk();
//         break;
//       default:
//         print('Pilihan tidak tersedia.');
//     }
//   }
// }
//
// CATATAN KERANGKA:
// - while membuat menu muncul berulang kali.
// - switch memilih function yang akan dijalankan.
// - List<Produk> menyimpan dua jenis object.
// - is membedakan Susu Steril dan Susu UHT.
// - indexWhere mencari posisi produk berdasarkan ID.
// - removeAt menghapus produk dari List.
// - nomor++ dilakukan hanya setelah object berhasil ditambahkan.
//
// ============================================================================
// 15. KESALAHAN UMUM DAN CARA MEMAHAMINYA
// ============================================================================
//
// 1. The method 'writeIn' isn't defined for the type 'Stdout'
//
//    Penyebab:
//    Salah menulis nama method.
//
//    Perbaikan:
//    stdout.writeln('Teks');
//    Huruf yang benar adalah huruf L kecil pada writeln.
//
// 2. Map<String, dynamic> tidak bisa dimasukkan ke List<String>
//
//    Penyebab:
//    Tipe data yang dimasukkan berbeda dengan tipe List.
//
//    Perbaikan:
//    Pastikan tipe List sesuai dengan data yang disimpan.
//    Dalam kasus ini gunakan List<Produk> untuk object produk.
//
// 3. Getter dipanggil dengan tanda kurung
//
//    Salah:
//    produk.getnama()
//
//    Benar:
//    produk.getnama
//
// 4. Setter dipanggil seperti function
//
//    Salah:
//    produk.setnama('Susu Baru')
//
//    Benar:
//    produk.setnama = 'Susu Baru'
//
// 5. Mengakses atribut private secara langsung
//
//    Salah dari file lain:
//    produk._harga
//
//    Gunakan getter:
//    produk.getharga
//
// 6. Membuat object dari abstract class
//
//    Salah:
//    var item = Produk();
//
//    Buat object dari class turunannya:
//    var item = Produksususteril(...);
//
// 7. Memanggil method mixin pada tipe yang tidak menggunakannya
//
//    Jangan panggil hargaDiskon() dari Produksusuuht.
//    Pada soal ini mixin Diskon hanya dipasang pada Produksususteril.
//
// 8. Menu tidak muncul lagi setelah satu pilihan
//
//    Penyebab umum:
//    Menu dan switch tidak berada di dalam perulangan while.
//
//    Perbaikan:
//    Letakkan pemanggilan tampilmenu() dan switch di dalam while.
//
// 9. ID bertambah meskipun produk gagal dibuat
//
//    Perbaikan:
//    Letakkan nomor++ setelah object berhasil dimasukkan ke katalog.
//
// 10. Salah tipe data untuk harga atau ID
//
//     Harga gunakan double.
//     ID gunakan int.
//     Input terminal awalnya berupa String, jadi perlu parse atau tryParse.
//
// ============================================================================
// 16. CHECKLIST BELAJAR UAS
// ============================================================================
//
// [ ] Saya memahami perbedaan class dan object.
// [ ] Saya memahami fungsi abstract class.
// [ ] Saya dapat menjelaskan mengapa Produk tidak bisa dibuat menjadi object.
// [ ] Saya memahami extends sebagai pewarisan.
// [ ] Saya dapat menjelaskan class induk dan class turunan.
// [ ] Saya memahami constructor dan penggunaan super.
// [ ] Saya dapat membaca data dengan getter.
// [ ] Saya dapat mengubah data dengan setter.
// [ ] Saya memahami mixin dan kata kunci with.
// [ ] Saya dapat menjelaskan fungsi mixin Diskon.
// [ ] Saya memahami List<Produk>.
// [ ] Saya memahami polymorphism.
// [ ] Saya dapat menggunakan operator is.
// [ ] Saya dapat membuat function.
// [ ] Saya memahami input dan output terminal.
// [ ] Saya dapat membuat menu dengan while dan switch-case.
// [ ] Saya dapat menambahkan produk Susu Steril.
// [ ] Saya dapat menambahkan produk Susu UHT.
// [ ] Saya dapat menampilkan semua produk.
// [ ] Saya dapat menghapus produk berdasarkan ID dan konfirmasi.
//
// URUTAN PRIORITAS LATIHAN:
// 1. Pahami abstract class, inheritance, dan mixin.
// 2. Pahami getter, setter, constructor, dan object.
// 3. Latih List<Produk> serta operator is.
// 4. Latih fitur tambah Susu Steril dan Susu UHT.
// 5. Latih fitur lihat produk.
// 6. Latih fitur hapus produk.
// 7. Satukan semua fitur ke file utama.
//
// BOBOT FITUR PADA KISI-KISI:
// - Struktur data dan menu utama : 10 poin
// - Tambah Susu Steril           : 25 poin
// - Tambah Susu UHT              : 15 poin
// - Lihat Produk                 : 20 poin
// - Hapus Produk                 : 25 poin
// - Kerapihan dan modularitas    :  5 poin
// - Total                        : 100 poin
//
// AKHIR CATATAN
// ============================================================================
//