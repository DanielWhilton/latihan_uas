import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main() {//Cara tambah data

  var idBerikutnya = 1;

  final List<Produk> katalog = [];

  var jalan = true;

  while (jalan) {
    tampilMenu();
    final pilihan = bacaInput("Pilih menu: ");
  
    switch (pilihan) {
      case '1':
        print('\nPilih jenis produk:');
        print('1. Susu Steril');
        print('2. Susu UHT');
        final nama = bacaInput('Nama produk: ');
        final jenis = bacaInput('Jenis produk: ');
        final harga = double.tryParse(bacaInput('Harga produk: '));
    
        if (harga == null) {
          print('Harga harus berupa angka');
          break;
        }

        if (jenis == '1') {
        final kemasan = bacaInput('Jenis kemasan: ');
        katalog.add(Produksususteril(
          id: idBerikutnya,
          nama: nama,
          kemasan: kemasan,
          harga: harga,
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
          print('Jenis produk tidak tersedia');
          break;
        }

      case '2':
      tampilkanProduk(katalog);
      break;
    }

    
  }
  // var produkbaru = Produksususteril(harga: 10000, id: 1, kemasan: 'kaca', nama: 'susu beruang');
  // var produkbaru2 = Produksususteril(harga: 12000, id: 2, kemasan: 'botol', nama: 'susu kambing');
  // var produkbaru3 = Produksusuuht(harga: 24000, id: 3, nama: 'susu uht', rasa: 'cokelat');
  // katalog.add(produkbaru);
  // katalog.add(produkbaru2);
  // katalog.add(produkbaru3);

  //Cara lihat data
  // for (var element in katalog) {
  //   if (element is Produksususteril) {
  //     print(element.getkemasan);
  //   }
  //   if (element is Produksusuuht) {
  //     print(element.getrasa);
  //   }
  // }

  

  

  
}

String bacaInput(String pesan) {
  stdout.write(pesan);
  return stdin.readLineSync()?.trim() ?? '';
}

void tampilMenu() {
    print("\n===============================================");
  print("          SISTEM SUPERMARKET APA ADANYA           ");
  print("===============================================");
  print("1. Tambah Produk");
  print("2. Lihat Produk");
  print("3. Hapus Produk");
}

void tampilkanProduk(List<Produk> katalog) {
  for (var element in katalog) {
    if (element is Produksususteril) {
      print(element.getkemasan);
    }
    if (element is Produksusuuht) {
      print(element.getrasa);
    }
  }
}