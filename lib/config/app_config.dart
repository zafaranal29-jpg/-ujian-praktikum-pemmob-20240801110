/// Konfigurasi identitas mahasiswa sekaligus aturan NIM Genap / Ganjil.
///
/// Semua aturan pada soal (format AppBar, layout Grid/List, tema, bahasa awal,
/// dan penempatan NIM pada data POST) dihitung otomatis dari digit terakhir NIM.
/// Cukup ganti nilai [nim] di bawah bila ingin memakai NIM lain.
class AppConfig {
  AppConfig._();

  static const String nim = '20240801110';
  static const String studentName = 'M Hafidz Al Zafaran';
  static const String kelas = 'KH001';
  static const String course = 'Pemrograman Mobile';
  static const String paket = 'Paket 2 - Personal Expense Tracker';

  /// Koordinat fallback kampus bila izin LBS ditolak (Universitas Esa Unggul).
  static const double campusLatitude = -6.1745;
  static const double campusLongitude = 106.7897;
  static const String campusName = 'Kampus Universitas Esa Unggul';

  static int get lastDigit => int.parse(nim.substring(nim.length - 1));

  static bool get isGanjil => lastDigit.isOdd;

  static bool get isGenap => !isGanjil;

  /// NIM Genap: '[Judul] - [NIM]' | NIM Ganjil: '[NIM] - [Judul]'.
  static String appBarTitle(String baseTitle) =>
      isGenap ? '$baseTitle - $nim' : '$nim - $baseTitle';

  /// NIM Genap memakai GridView 2 kolom, NIM Ganjil memakai ListView.
  static bool get useGrid => isGenap;

  /// Bahasa awal: NIM Genap = Indonesia, NIM Ganjil = Inggris.
  static String get defaultLanguageCode => isGenap ? 'id' : 'en';
}
