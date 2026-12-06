Sistem Manajemen Hotel

File utama: main3.dart

File pendukung:
- kamar.dart: abstract class / kelas induk
- kamar_standard.dart: KamarStandard
- kamar_deluxe.dart: KamarDeluxe
- diskon.dart: mixin Diskon

Cara menjalankan:
1. Buka terminal pada folder ini.
2. Jalankan: dart main3.dart

Catatan:
- Class turunan yang menggunakan Mixin Diskon meminta input diskon saat penambahan data.
- Class turunan lainnya tidak menerapkan diskon.
- Data disimpan sementara dalam List dan akan hilang setelah program ditutup.
