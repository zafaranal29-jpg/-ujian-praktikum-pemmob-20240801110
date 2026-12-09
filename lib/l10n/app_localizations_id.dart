// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Pelacak Pengeluaran Pribadi';

  @override
  String get appSubtitle => 'Ujian Praktikum Pemrograman Mobile';

  @override
  String get startTracking => 'Mulai Mencatat';

  @override
  String get totalExpense => 'Total Pengeluaran';

  @override
  String get addExpense => 'Tambah Pengeluaran';

  @override
  String get expenseName => 'Nama Pengeluaran';

  @override
  String get amount => 'Nominal';

  @override
  String get location => 'Lokasi';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get enterExpenseName => 'Masukkan nama pengeluaran';

  @override
  String get enterAmount => 'Masukkan nominal';

  @override
  String get delete => 'Hapus';

  @override
  String get save => 'Simpan';

  @override
  String get cancel => 'Batal';

  @override
  String get yes => 'Ya';

  @override
  String get no => 'Tidak';

  @override
  String get expenseList => 'Daftar Pengeluaran';

  @override
  String get detailTitle => 'Detail Pengeluaran';

  @override
  String get coordinates => 'Koordinat';

  @override
  String get noLocation => 'Belum ada titik lokasi';

  @override
  String get simulationData => 'Data simulasi';

  @override
  String get apiTitle => 'Judul asli dari API';

  @override
  String get noData =>
      'Belum ada pengeluaran. Tekan tombol tambah untuk mencatat.';

  @override
  String get retry => 'Coba Lagi';

  @override
  String get refresh => 'Muat Ulang';

  @override
  String get loading => 'Memuat data...';

  @override
  String get errorLoading => 'Gagal memuat data';

  @override
  String get getLocation => 'Ambil Titik Lokasi';

  @override
  String get locating => 'Mengambil lokasi...';

  @override
  String get locationFallback =>
      'Izin lokasi ditolak — memakai koordinat kampus.';

  @override
  String get locationReady => 'Titik lokasi berhasil diambil';

  @override
  String get requiredField => 'Wajib diisi';

  @override
  String get invalidAmount => 'Nominal harus berupa angka lebih dari 0';

  @override
  String get expenseAdded => 'Pengeluaran berhasil ditambahkan';

  @override
  String get expenseDeleted => 'Pengeluaran berhasil dihapus';

  @override
  String get confirmDelete => 'Hapus pengeluaran ini?';

  @override
  String get reportTitle => 'Laporan & Pengaturan';

  @override
  String get statistics => 'Rekapitulasi';

  @override
  String get totalTransactions => 'Jumlah Transaksi';

  @override
  String get averageExpense => 'Rata-rata Pengeluaran';

  @override
  String get highestExpense => 'Pengeluaran Terbesar';

  @override
  String get language => 'Bahasa';

  @override
  String get indonesian => 'Indonesia';

  @override
  String get english => 'Inggris';

  @override
  String get theme => 'Tema';

  @override
  String get lightMode => 'Mode Terang';

  @override
  String get studentProfile => 'Profil Mahasiswa';

  @override
  String get studentName => 'Nama';

  @override
  String get nim => 'NIM';

  @override
  String get kelas => 'Kelas';

  @override
  String get paketSoal => 'Paket Soal';

  @override
  String get categoryNim => 'Kategori NIM';

  @override
  String get genap => 'Genap';

  @override
  String get ganjil => 'Ganjil';

  @override
  String get storageLocal => 'Data tersimpan lokal (expenses.json)';

  @override
  String get storageApi => 'Data awal dari REST API';

  @override
  String nimNote(String nim) {
    return 'Sesuai aturan NIM Genap, NIM $nim otomatis disertakan pada judul data POST.';
  }
}
