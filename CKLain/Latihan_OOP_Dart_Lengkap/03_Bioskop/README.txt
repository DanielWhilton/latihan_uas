Sistem Pemesanan Tiket Bioskop

File utama: main3.dart

File pendukung:
- tiket_bioskop.dart: abstract class / kelas induk
- tiket_reguler.dart: TiketReguler
- tiket_vip.dart: TiketVIP
- diskon.dart: mixin Diskon

Cara menjalankan:
1. Buka terminal pada folder ini.
2. Jalankan: dart main3.dart

Catatan:
- Class turunan yang menggunakan Mixin Diskon meminta input diskon saat penambahan data.
- Class turunan lainnya tidak menerapkan diskon.
- Data disimpan sementara dalam List dan akan hilang setelah program ditutup.
