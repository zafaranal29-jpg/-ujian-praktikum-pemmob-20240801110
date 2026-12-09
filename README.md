# Ujian Praktikum Pemrograman Mobile — Paket 2: Personal Expense Tracker

Aplikasi Flutter untuk mencatat pengeluaran pribadi mahasiswa: data awal diambil dari REST API,
pengguna dapat menambah dan menghapus catatan, total pengeluaran dihitung otomatis, titik lokasi
diambil lewat LBS, data disimpan persisten ke JSON lokal, serta antarmuka tersedia dalam Bahasa
Indonesia dan Inggris (ID/EN).

| Keterangan | Isi |
|---|---|
| **Nama Lengkap** | M Hafidz Al Zafaran |
| **NIM** | 20240801110 |
| **Kelas** | KH001 |
| **Mata Kuliah** | Pemrograman Mobile |
| **Kategori NIM** | **Genap** (digit terakhir 0) |
| **Paket Soal** | **Paket 2 — Personal Expense Tracker** |
| **Nama project** | `ujian_praktikum` |

> Sesuai tabel pembagian paket pada soal, NIM berakhiran 0 dipetakan ke Paket 1, namun pengerjaan
> mengikuti arahan dosen untuk **Paket 2** dengan seluruh aturan **NIM Genap**.

---

## 1. Aturan NIM Genap yang diterapkan

| Aspek | Aturan NIM Genap | Implementasi di aplikasi |
|---|---|---|
| Identitas UI (AppBar) | Judul diakhiri ` - [NIM]` | `"Pelacak Pengeluaran Pribadi - 20240801110"` (`AppConfig.appBarTitle`) |
| Layout data | **GridView 2 kolom** | `HomeScreen._buildGrid` → `SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2)` |
| Tema utama | **Biru / Indigo** | `AppTheme.seedColor = Colors.indigo` (`ColorScheme.fromSeed`) |
| Bahasa default | **Indonesia** | `SettingsController` default locale `id` |
| Data POST | NIM wajib ada di **judul** | `ApiService.buildPayload` → `"<judul> [NIM 20240801110]"` |

Semua aturan dihitung otomatis dari digit terakhir NIM, cukup ubah satu konstanta di
`lib/config/app_config.dart` (`AppConfig.nim`) — format AppBar, layout, tema, dan bahasa awal
akan menyesuaikan sendiri.

---

## 2. Lima halaman inti & navigasi

| # | Halaman | File | Isi |
|---|---|---|---|
| 1 | Splash / Onboarding | `lib/screens/splash_screen.dart` | Identitas mahasiswa (nama, NIM, kelas, kategori NIM, paket) + tombol **Mulai Mencatat** |
| 2 | Daftar Pengeluaran | `lib/screens/home_screen.dart` | Kartu ringkasan **Total Pengeluaran** + GridView 2 kolom, tombol hapus, FAB tambah |
| 3 | Tambah Pengeluaran | `lib/screens/add_expense_screen.dart` | Form nama + nominal (validasi), tombol **Ambil Titik Lokasi** (LBS), indikator loading, SnackBar |
| 4 | Detail Pengeluaran | `lib/screens/detail_screen.dart` | Nama, nominal, koordinat lokasi, ID data, tombol hapus |
| 5 | Laporan & Pengaturan | `lib/screens/report_screen.dart` | Rekap (jumlah, rata-rata, total), pengubah bahasa ID/EN, switch Mode Gelap, profil mahasiswa |

Navigasi memakai **Named Routes** (`MaterialApp.routes` + `onGenerateRoute` untuk halaman detail
yang menerima objek `Expense` sebagai argumen).

---

## 3. Thematic Design

- `ThemeData` Material 3 hasil `ColorScheme.fromSeed(seedColor: Colors.indigo)`.
- Tersedia `light()` dan `dark()`, switch **Mode Gelap** ada di AppBar halaman utama
  (ikon matahari/bulan) dan juga di halaman Laporan & Pengaturan.

## 4. Model & REST API

`lib/models/expense.dart` — class `Expense`:

```dart
final int id;
final String title;
final int amount;
final double latitude;
final double longitude;
Expense.fromJson(...);
Map<String, dynamic> toJson();
```

| Operasi | Endpoint | Keterangan |
|---|---|---|
| GET (5 data awal) | `https://jsonplaceholder.typicode.com/posts?_limit=5` | `amount` disimulasikan `id * 10000` (ditandai badge **Data simulasi**), `latitude/longitude` default `0.0`. Karena jsonplaceholder mengembalikan judul artikel Latin (lorem ipsum), item ditampilkan dengan nama pengeluaran simulasi yang mudah dibaca, sedangkan judul asli API disimpan pada `sourceTitle` dan ditampilkan di halaman detail |
| POST (tambah) | `https://jsonplaceholder.typicode.com/posts` | Payload: `title` (sudah memuat NIM), `amount`, `latitude`, `longitude`, `userId` |
| DELETE (hapus) | `https://jsonplaceholder.typicode.com/posts/{id}` | Dipanggil dari tombol hapus pada kartu/detail |

Contoh payload POST yang dikirim aplikasi:

```json
{
  "title": "Makan siang [NIM 20240801110]",
  "amount": 45000,
  "latitude": -6.1745,
  "longitude": 106.7897,
  "userId": 1
}
```

## 5. Location Based Service (LBS)

`lib/services/location_service.dart` memakai `geolocator`:

1. Cek layanan lokasi → 2. minta izin → 3. `getCurrentPosition` (akurasi high, timeout 12 detik).
4. Bila izin ditolak / plugin tidak tersedia / timeout → **fallback koordinat kampus**
   `-6.1745, 106.7897` dan UI menampilkan keterangan bahwa lokasi memakai titik kampus.

Izin Android sudah dideklarasikan di `android/app/src/main/AndroidManifest.xml`
(`ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, `INTERNET`).

## 6. Penyimpanan data (Local JSON)

`lib/services/json_file_store.dart` (dipilih saat compile):

- **Android/iOS/desktop** → `expenses.json` di *Application Documents Directory* via `path_provider`.
- **Web** → stub (data hanya bertahan selama sesi) karena `dart:io` tidak tersedia di browser.

Alur sinkronisasi (`ExpenseController.load`): muat file tersimpan → jika kosong, GET 5 data awal
dari API → simpan ke `expenses.json`. Setiap tambah/hapus langsung menulis ulang file.

## 7. Internationalization (i18n)

- `l10n.yaml` + `lib/l10n/app_id.arb` dan `lib/l10n/app_en.arb`.
- Generated class: `AppLocalizations` (`flutter gen-l10n`, aktif otomatis lewat `generate: true`).
- Bahasa awal **Indonesia** (NIM Genap), bisa diganti ke Inggris dari halaman Laporan & Pengaturan.
- Teks wajib yang diterjemahkan: *Personal Expense Tracker, Add Expense, Delete, Total Expense,
  Expense Name, Amount, Location, Dark Mode, Enter expense name* — semuanya ada di kedua file ARB.

---

## 8. Struktur project

```
ujian_praktikum/
├── lib/
│   ├── config/app_config.dart          # NIM, identitas, aturan Genap/Ganjil
│   ├── l10n/                           # app_id.arb, app_en.arb + hasil generate
│   ├── models/expense.dart             # model + fromJson/toJson
│   ├── screens/                        # 5 halaman inti
│   ├── services/
│   │   ├── api_service.dart            # GET / POST / DELETE
│   │   ├── json_file_store*.dart       # penyimpanan lokal (io/web stub)
│   │   └── location_service.dart       # LBS + fallback kampus
│   ├── state/                          # ExpenseController, SettingsController, scopes
│   ├── theme/app_theme.dart            # ThemeData light & dark
│   ├── utils/formatters.dart           # format Rupiah & koordinat
│   ├── widgets/expense_card.dart       # kartu item (grid & list)
│   └── main.dart                       # MaterialApp, routing, locale, theme
├── test/
│   ├── models/expense_test.dart        # unit test Expense.fromJson & payload POST
│   ├── logic/expense_calculation_test.dart  # unit test total & tambah/hapus
│   └── widget/home_widget_test.dart    # widget test AppBar NIM & Total Pengeluaran
├── docs/screenshots/                   # screenshot 5 halaman inti
├── release/                            # app-release.apk
└── l10n.yaml
```

---

## 9. Cara menjalankan

```bash
flutter pub get
flutter gen-l10n
flutter run                 # perangkat/emulator Android
flutter test                # menjalankan seluruh pengujian
flutter build apk --release # build APK rilis
```

---

## 10. Screenshot lima halaman inti

| 1. Splash / Onboarding | 2. Daftar Pengeluaran (GridView 2 kolom) |
|---|---|
| ![Splash](docs/screenshots/01-splash.png) | ![Home](docs/screenshots/02-home-light.png) |

| 3. Tambah Pengeluaran (form + LBS) | 4. Detail Pengeluaran (koordinat) |
|---|---|
| ![Tambah](docs/screenshots/03-add-form.png) | ![Detail](docs/screenshots/04-detail.png) |

| 5. Laporan & Pengaturan (ID, Light) | 5b. Laporan & Pengaturan (EN) |
|---|---|
| ![Laporan](docs/screenshots/05-report.png) | ![Laporan EN](docs/screenshots/06-report-en.png) |

**Mode Gelap (Bahasa Inggris):**

![Home Dark](docs/screenshots/07-home-dark.png)

---

## 11. Bukti pengujian (`flutter test`)

```
00:00 +0: loading C:/flutter/ujian_praktikum/test/logic/expense_calculation_test.dart
00:00 +1: test/logic/expense_calculation_test.dart: Perhitungan total pengeluaran totalOf menjumlahkan seluruh nominal
00:00 +2: test/models/expense_test.dart: Expense.fromJson memetakan data API jsonplaceholder & menerapkan nominal simulasi
00:00 +3: test/logic/expense_calculation_test.dart: total & rata-rata bernilai 0 untuk daftar kosong
00:00 +4: test/models/expense_test.dart: Expense.fromJson memakai amount, latitude, dan longitude bila tersedia
00:00 +5: test/models/expense_test.dart: Expense.fromJson aman terhadap field kosong / tipe string
00:00 +6: test/models/expense_test.dart: toJson -> fromJson konsisten (round trip)
00:00 +7: test/models/expense_test.dart: ApiService.buildPayload NIM Genap: NIM disertakan pada judul data POST
00:00 +8: test/models/expense_test.dart: format judul AppBar mengikuti kategori NIM
00:00 +9: test/logic/expense_calculation_test.dart: total bertambah saat item ditambah dan berkurang saat dihapus
00:00 +10: test/logic/expense_calculation_test.dart: data tersimpan dibaca ulang dari store lokal
00:01 +11: test/models/expense_test.dart: ApiService.fetchExpenses (GET) memakai nama simulasi yang ramah dan menyimpan judul asli API
00:03 +12: test/widget/home_widget_test.dart: Splash menampilkan identitas NIM mahasiswa
00:05 +13: test/widget/home_widget_test.dart: Halaman utama menampilkan AppBar berisi NIM & Total Pengeluaran
00:06 +14: test/widget/home_widget_test.dart: Tombol tambah membuka form dengan validasi kosong
00:06 +14: All tests passed!
```

5 tahapan pengujian yang diminta soal:

1. **Unit test model** — `Expense.fromJson` (termasuk penerapan `amount = id * 10000`).
2. **Unit test perhitungan total** — penjumlahan, rata-rata, berkurang setelah item dihapus.
3. **Widget test antarmuka** — AppBar memuat NIM + label **Total Pengeluaran** + tombol tambah.
4. **Eksekusi bukti** — perintah `flutter test` → **All tests passed!** (14 test).
5. **Build & rilis APK** — lihat bagian 12.

---

## 12. Build & rilis APK

```bash
flutter build apk --release
```

Hasil build disalin ke `release/app-release.apk` (lampirkan juga ke GitHub Releases bila diminta).
