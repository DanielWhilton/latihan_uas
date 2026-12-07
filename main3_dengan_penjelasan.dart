// IMPORT LIBRARY INPUT/OUTPUT: dart:io menyediakan stdin untuk membaca input
// dan stdout untuk menampilkan teks ke terminal.
import 'dart:io';

// IMPORT CLASS: Produk menjadi class induk/tipe umum untuk katalog.
// Dua file berikut berisi class produk turunan dengan atribut khusus masing-masing.
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

// FUNCTION UTAMA: eksekusi program dimulai dari main().
void main() {
  // Penanda perulangan menu. Nilainya tetap true pada kode asli ini.
  bool jalan = true;
  // LIST: menyimpan kumpulan object Produk, termasuk object dari class turunannya.
  List<Produk> katalog = [];
  // Nomor ID pertama yang akan diberikan saat membuat produk baru.
  int nomor = 1;

  // FUNCTION tampilmenu(): menampilkan pilihan menu utama kepada pengguna.
  tampilmenu() {
    stdout.writeln('==========================');
    stdout.writeln('--Supermarket Apa Adanya--');
    stdout.writeln('==========================');
    stdout.writeln('1. Tambah Produk');
    stdout.writeln('2. Lihat Produk');
    stdout.writeln('3. Hapus Produk');
    stdout.writeln('==========================');
  }

  // FUNCTION tambahproduk(): menerima input dan membuat object produk baru.
  tambahproduk() {
    stdout.writeln('-- Tambah Produk --');
    stdout.writeln('==========================');
    stdout.writeln('1. Produk Susu Steril');
    stdout.writeln('2. Produk Susu UHT');
    stdout.writeln('==========================');
    // Meminta pengguna memilih jenis produk yang akan ditambahkan.
    stdout.write('Pilih Produk (1/2): ');
    // readLineSync() membaca teks; int.parse() mengubah teks tersebut menjadi int.
    var input = int.parse(stdin.readLineSync()!);
    // SWITCH memilih proses berdasarkan jenis produk yang dipilih.
    switch (input) {
      // CASE 1: proses penambahan Produk Susu Steril.
      case 1:
        // Meminta nama produk susu steril.
        stdout.write('Nama Produk Susu Steril : ');
        var inputnama = stdin.readLineSync()!;
        // Meminta harga dan mengubah input menjadi double (angka desimal).
        stdout.write('Harga Produk Susu Steril : ');
        var inputharga = double.parse(stdin.readLineSync()!);
        // Meminta pilihan kemasan: 1 untuk Kaca atau 2 untuk Kaleng.
        stdout.write('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng): ');
        var inputkemasan = int.parse(stdin.readLineSync()!);
        // Menanyakan apakah produk mendapatkan diskon.
        stdout.write('Apakah ada Diskon (ya/tidak) : ');
        var verifdiskon = stdin.readLineSync()!;
        // Nilai awal diskon 0 berarti belum ada diskon.
        var inputdiskon = 0;
        // Jika jawaban tepat 'ya', program meminta persentase diskon.
        if (verifdiskon == 'ya') {
          stdout.write('Berapa persen diskon ? (tanpa %): ');
          inputdiskon = int.parse(stdin.readLineSync()!);
        }
        // Mengubah angka pilihan kemasan menjadi teks yang disimpan pada object.
        var kemasan;
        // IF/ELSE menentukan nilai kemasan berdasarkan pilihan pengguna.
        if (inputkemasan == 1) {
          kemasan = 'Kaca';
        } else if (inputkemasan == 2) {
          kemasan = 'Kaleng';
        } else {
          kemasan = '';
        }

        // CONSTRUCTOR: membuat object Produksususteril dengan named parameter.
        var produkbaru = Produksususteril(
          // ID produk diambil dari variabel nomor.
          id: nomor,
          // Mengirim nama yang telah dimasukkan pengguna.
          nama: inputnama,
          // Mengirim harga produk.
          harga: inputharga,
          // Mengirim jenis kemasan yang sudah diterjemahkan menjadi teks.
          kemasan: kemasan,
        );

        // Jika diskon lebih dari 0, hitung dan simpan harga setelah diskon.
        if (inputdiskon > 0) {
          // Setter sethargadiskon digunakan untuk mengisi nilai harga diskon.
          produkbaru.sethargadiskon = produkbaru.hargaDiskon(
            // Parameter pertama adalah persentase diskon.
            inputdiskon,
            // Getter getharga mengambil harga asli dari object.
            produkbaru.getharga,
          );
        }
        // LIST add(): memasukkan object susu steril ke dalam katalog.
        katalog.add(produkbaru);

        // Mengakhiri case 1 agar tidak lanjut ke case berikutnya.
        break;
      // CASE 2: proses penambahan Produk Susu UHT.
      case 2:
        // Meminta nama produk susu UHT.
        stdout.write('Nama Produk Susu UHT : ');
        var inputnama = stdin.readLineSync()!;
        // Meminta harga produk susu UHT dan mengubah input menjadi double.
        stdout.write('Harga Produk Susu UHT : ');
        var inputharga = double.parse(stdin.readLineSync()!);
        // Meminta informasi rasa produk susu UHT.
        stdout.write('Rasa Produk Susu UHT: ');
        var inputrasa = stdin.readLineSync()!;

        // Membuat object Produksusuuht menggunakan constructor.
        var produkbaru = Produksusuuht(
          // ID produk menggunakan nomor yang sedang aktif.
          id: nomor,
          // Mengirim nama produk.
          nama: inputnama,
          // Mengirim harga produk.
          harga: inputharga,
          // Mengirim rasa produk.
          rasa: inputrasa,
        );
        // Menambahkan object susu UHT ke List katalog.
        katalog.add(produkbaru);
        // Mengakhiri case 2.
        break;
      // DEFAULT berjalan jika pilihan jenis produk bukan 1 atau 2.
      default:
    }
    // Menaikkan nomor untuk ID produk berikutnya. Pada kode asli, baris ini
    // tetap dijalankan setelah switch, termasuk ketika pilihan tidak valid.
    nomor++;
    // Menampilkan pesan setelah switch. Pada kode asli, pesan ini juga tetap
    // tampil setelah pilihan default karena tidak ada validasi tambahan di sini.
    print('Produk berhasil ditambahkan');
  }

  // FUNCTION lihatproduk(): menampilkan seluruh object yang tersimpan di katalog.
  lihatproduk() {
    stdout.writeln('-- Lihat Produk --');
    stdout.writeln('==========================');
    // Nomor urut tampilan dimulai dari 1 setiap kali daftar ditampilkan.
    var nomor = 1;
    // Memeriksa apakah katalog tidak memiliki data.
    if (katalog.length == 0) {
      // Pesan ditampilkan jika List kosong.
      print('Katalog masih kosong');
    } else {
      // FOR-IN: mengambil setiap object dari katalog satu per satu.
      for (var element in katalog) {
        // OPERATOR is memeriksa apakah object merupakan Produksususteril.
        if (element is Produksususteril) {
          // Menampilkan data khusus susu steril, termasuk kemasan dan diskon.
          print(
            // Getter mengambil nilai atribut. Ternary memilih harga diskon jika
            // nilainya lebih dari 0; jika tidak, teks 'Tidak ada Diskon' ditampilkan.
            '${nomor}. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | ${element.gethargadiskon > 0 ? element.gethargadiskon : 'Tidak ada Diskon'}',
          );
        // Jika bukan susu steril, periksa apakah object merupakan Produk Susu UHT.
        } else if (element is Produksusuuht) {
          // Menampilkan data susu UHT, termasuk rasa.
          print(
            // getrasa adalah getter untuk atribut rasa pada produk UHT.
            '${nomor}. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}',
          );
        }
        // Menambah nomor urut tampilan untuk baris produk berikutnya.
        nomor++;
      }
    }
  }

  // FUNCTION hapusproduk(): mencari produk berdasarkan ID dan menghapusnya
  // setelah pengguna memberikan konfirmasi.
  hapusproduk() {
    // Tampilkan katalog lebih dahulu agar pengguna dapat melihat ID produk.
    lihatproduk();
    // Proses penghapusan hanya dilanjutkan jika katalog berisi produk.
    if (katalog.length > 0) {
      // Meminta ID produk yang ingin dihapus.
      stdout.write('Pilih id produk yang mau dihapus (1/2/3...) : ');
      // Mengubah input ID dari String menjadi int.
      var input = int.parse(stdin.readLineSync()!);
      // -1 menjadi penanda bahwa ID belum ditemukan.
      var posisi = -1;
      // Variabel ini akan menyimpan object yang cocok dengan ID input.
      var produkterpilih;
      // Perulangan memeriksa setiap posisi/index di dalam List katalog.
      for (var i = 0; i < katalog.length; i++) {
        // Membandingkan ID object pada index ke-i dengan ID dari pengguna.
        if (katalog[i].getid == input) {
          // Menyimpan object yang ditemukan agar namanya dapat ditampilkan.
          produkterpilih = katalog[i];
          // Menyimpan index List; removeAt() membutuhkan index, bukan ID.
          posisi = i;
          // Menghentikan pencarian karena produk sudah ditemukan.
          break;
        }
      }

      // Jika posisi masih -1, berarti ID tidak ditemukan di katalog.
      if (posisi == -1) {
        // Memberi tahu pengguna bahwa produk tidak tersedia.
        print('Produk tidak ada dalam list');
      // Jika ditemukan, minta konfirmasi sebelum benar-benar menghapus.
      } else {
        // Menampilkan nama produk yang akan dihapus.
        stdout.write(
          'Apakah Anda yakin hapus produk ${produkterpilih.getnama}? (ya/tidak): ',
        );
        // Membaca jawaban konfirmasi pengguna.
        var verifinput = stdin.readLineSync()!;
        // Penghapusan dilakukan hanya jika jawaban sama persis dengan 'ya'.
        if (verifinput == 'ya') {
          // removeAt(posisi) menghapus object pada index yang ditemukan tadi.
          katalog.removeAt(posisi);
          // Pesan bahwa penghapusan berhasil.
          print('Produk berhasil dihapus');
        } else {
          // Jika jawaban bukan 'ya', data tidak dihapus.
          print('Produk tidak jadi dihapus');
        }
      }
    }
  }

  // WHILE LOOP: selama jalan bernilai true, menu utama terus diulang.
  // Catatan: pada kode asli tidak ada pilihan menu yang mengubah jalan menjadi false,
  // sehingga perulangan tidak berhenti melalui menu. Program dapat dihentikan dari terminal.
  while (jalan == true) {
    // Memanggil function untuk menampilkan menu utama.
    tampilmenu();
    // Meminta pengguna memilih salah satu menu 1, 2, atau 3.
    stdout.write('Pilih Menu (1/2/3): ');
    // Mengubah input menu dari teks menjadi bilangan bulat.
    var input = int.parse(stdin.readLineSync()!);
    // SWITCH-CASE mengarahkan program ke function sesuai pilihan pengguna.
    switch (input) {
      // CASE 1 menjalankan proses tambah produk.
      case 1:
        // Memanggil function tambahproduk().
        tambahproduk();
        // Mengakhiri case 1.
        break;
      // CASE 2 menjalankan proses melihat katalog.
      case 2:
        // Memanggil function lihatproduk().
        lihatproduk();
        // Mengakhiri case 2.
        break;
      // CASE 3 menjalankan proses hapus produk.
      case 3:
        // Memanggil function hapusproduk().
        hapusproduk();
        // Mengakhiri case 3.
        break;
      // DEFAULT untuk input menu selain 1, 2, atau 3.
      default:
    }
  }
}
