Sistem Manajemen Salon

File utama: main3.dart

File pendukung:
- layanan_salon.dart: abstract class / kelas induk
- potong_rambut.dart: PotongRambut
- perawatan_rambut.dart: PerawatanRambut
- diskon.dart: mixin Diskon

Cara menjalankan:
1. Buka terminal pada folder ini.
2. Jalankan: dart main3.dart

Catatan:
- Class turunan yang menggunakan Mixin Diskon meminta input diskon saat penambahan data.
- Class turunan lainnya tidak menerapkan diskon.
- Data disimpan sementara dalam List dan akan hilang setelah program ditutup.
