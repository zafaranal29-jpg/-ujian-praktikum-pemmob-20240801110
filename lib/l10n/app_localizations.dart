import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// Judul aplikasi (Personal Expense Tracker)
  ///
  /// In id, this message translates to:
  /// **'Pelacak Pengeluaran Pribadi'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Ujian Praktikum Pemrograman Mobile'**
  String get appSubtitle;

  /// No description provided for @startTracking.
  ///
  /// In id, this message translates to:
  /// **'Mulai Mencatat'**
  String get startTracking;

  /// Judul kartu ringkasan total
  ///
  /// In id, this message translates to:
  /// **'Total Pengeluaran'**
  String get totalExpense;

  /// Judul halaman form tambah data
  ///
  /// In id, this message translates to:
  /// **'Tambah Pengeluaran'**
  String get addExpense;

  /// Label input nama pengeluaran
  ///
  /// In id, this message translates to:
  /// **'Nama Pengeluaran'**
  String get expenseName;

  /// Label input nominal
  ///
  /// In id, this message translates to:
  /// **'Nominal'**
  String get amount;

  /// Label lokasi / koordinat
  ///
  /// In id, this message translates to:
  /// **'Lokasi'**
  String get location;

  /// Label switch tema gelap
  ///
  /// In id, this message translates to:
  /// **'Mode Gelap'**
  String get darkMode;

  /// Hint input nama pengeluaran
  ///
  /// In id, this message translates to:
  /// **'Masukkan nama pengeluaran'**
  String get enterExpenseName;

  /// No description provided for @enterAmount.
  ///
  /// In id, this message translates to:
  /// **'Masukkan nominal'**
  String get enterAmount;

  /// Aksi hapus data
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;

  /// No description provided for @yes.
  ///
  /// In id, this message translates to:
  /// **'Ya'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In id, this message translates to:
  /// **'Tidak'**
  String get no;

  /// No description provided for @expenseList.
  ///
  /// In id, this message translates to:
  /// **'Daftar Pengeluaran'**
  String get expenseList;

  /// No description provided for @detailTitle.
  ///
  /// In id, this message translates to:
  /// **'Detail Pengeluaran'**
  String get detailTitle;

  /// No description provided for @coordinates.
  ///
  /// In id, this message translates to:
  /// **'Koordinat'**
  String get coordinates;

  /// No description provided for @noLocation.
  ///
  /// In id, this message translates to:
  /// **'Belum ada titik lokasi'**
  String get noLocation;

  /// No description provided for @simulationData.
  ///
  /// In id, this message translates to:
  /// **'Data simulasi'**
  String get simulationData;

  /// No description provided for @apiTitle.
  ///
  /// In id, this message translates to:
  /// **'Judul asli dari API'**
  String get apiTitle;

  /// No description provided for @noData.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pengeluaran. Tekan tombol tambah untuk mencatat.'**
  String get noData;

  /// No description provided for @retry.
  ///
  /// In id, this message translates to:
  /// **'Coba Lagi'**
  String get retry;

  /// No description provided for @refresh.
  ///
  /// In id, this message translates to:
  /// **'Muat Ulang'**
  String get refresh;

  /// No description provided for @loading.
  ///
  /// In id, this message translates to:
  /// **'Memuat data...'**
  String get loading;

  /// No description provided for @errorLoading.
  ///
  /// In id, this message translates to:
  /// **'Gagal memuat data'**
  String get errorLoading;

  /// No description provided for @getLocation.
  ///
  /// In id, this message translates to:
  /// **'Ambil Titik Lokasi'**
  String get getLocation;

  /// No description provided for @locating.
  ///
  /// In id, this message translates to:
  /// **'Mengambil lokasi...'**
  String get locating;

  /// No description provided for @locationFallback.
  ///
  /// In id, this message translates to:
  /// **'Izin lokasi ditolak — memakai koordinat kampus.'**
  String get locationFallback;

  /// No description provided for @locationReady.
  ///
  /// In id, this message translates to:
  /// **'Titik lokasi berhasil diambil'**
  String get locationReady;

  /// No description provided for @requiredField.
  ///
  /// In id, this message translates to:
  /// **'Wajib diisi'**
  String get requiredField;

  /// No description provided for @invalidAmount.
  ///
  /// In id, this message translates to:
  /// **'Nominal harus berupa angka lebih dari 0'**
  String get invalidAmount;

  /// No description provided for @expenseAdded.
  ///
  /// In id, this message translates to:
  /// **'Pengeluaran berhasil ditambahkan'**
  String get expenseAdded;

  /// No description provided for @expenseDeleted.
  ///
  /// In id, this message translates to:
  /// **'Pengeluaran berhasil dihapus'**
  String get expenseDeleted;

  /// No description provided for @confirmDelete.
  ///
  /// In id, this message translates to:
  /// **'Hapus pengeluaran ini?'**
  String get confirmDelete;

  /// No description provided for @reportTitle.
  ///
  /// In id, this message translates to:
  /// **'Laporan & Pengaturan'**
  String get reportTitle;

  /// No description provided for @statistics.
  ///
  /// In id, this message translates to:
  /// **'Rekapitulasi'**
  String get statistics;

  /// No description provided for @totalTransactions.
  ///
  /// In id, this message translates to:
  /// **'Jumlah Transaksi'**
  String get totalTransactions;

  /// No description provided for @averageExpense.
  ///
  /// In id, this message translates to:
  /// **'Rata-rata Pengeluaran'**
  String get averageExpense;

  /// No description provided for @highestExpense.
  ///
  /// In id, this message translates to:
  /// **'Pengeluaran Terbesar'**
  String get highestExpense;

  /// No description provided for @language.
  ///
  /// In id, this message translates to:
  /// **'Bahasa'**
  String get language;

  /// No description provided for @indonesian.
  ///
  /// In id, this message translates to:
  /// **'Indonesia'**
  String get indonesian;

  /// No description provided for @english.
  ///
  /// In id, this message translates to:
  /// **'Inggris'**
  String get english;

  /// No description provided for @theme.
  ///
  /// In id, this message translates to:
  /// **'Tema'**
  String get theme;

  /// No description provided for @lightMode.
  ///
  /// In id, this message translates to:
  /// **'Mode Terang'**
  String get lightMode;

  /// No description provided for @studentProfile.
  ///
  /// In id, this message translates to:
  /// **'Profil Mahasiswa'**
  String get studentProfile;

  /// No description provided for @studentName.
  ///
  /// In id, this message translates to:
  /// **'Nama'**
  String get studentName;

  /// No description provided for @nim.
  ///
  /// In id, this message translates to:
  /// **'NIM'**
  String get nim;

  /// No description provided for @kelas.
  ///
  /// In id, this message translates to:
  /// **'Kelas'**
  String get kelas;

  /// No description provided for @paketSoal.
  ///
  /// In id, this message translates to:
  /// **'Paket Soal'**
  String get paketSoal;

  /// No description provided for @categoryNim.
  ///
  /// In id, this message translates to:
  /// **'Kategori NIM'**
  String get categoryNim;

  /// No description provided for @genap.
  ///
  /// In id, this message translates to:
  /// **'Genap'**
  String get genap;

  /// No description provided for @ganjil.
  ///
  /// In id, this message translates to:
  /// **'Ganjil'**
  String get ganjil;

  /// No description provided for @storageLocal.
  ///
  /// In id, this message translates to:
  /// **'Data tersimpan lokal (expenses.json)'**
  String get storageLocal;

  /// No description provided for @storageApi.
  ///
  /// In id, this message translates to:
  /// **'Data awal dari REST API'**
  String get storageApi;

  /// No description provided for @nimNote.
  ///
  /// In id, this message translates to:
  /// **'Sesuai aturan NIM Genap, NIM {nim} otomatis disertakan pada judul data POST.'**
  String nimNote(String nim);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
