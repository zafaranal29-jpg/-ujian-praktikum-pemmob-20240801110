# Ujian Praktikum Pemrograman Mobile — Paket 2: Personal Expense Tracker

Aplikasi Flutter `ujian_praktikum` untuk mencatat pengeluaran pribadi: data awal dari REST API,
bisa tambah/hapus data, total dihitung otomatis, ambil titik lokasi (LBS), simpan ke JSON lokal,
dan tersedia dua bahasa (ID/EN).

| Keterangan | Isi |
|---|---|
| **Nama** | M Hafidz Al Zafaran |
| **NIM** | 20240801110 |
| **Kelas** | KH001 |
| **Mata Kuliah** | Pemrograman Mobile |
| **Kategori NIM** | **Genap** (digit terakhir 0) |
| **Paket Soal** | **Paket 2 — Personal Expense Tracker** |

---

## 1. Aturan NIM Genap

| Aspek | Aturan | Implementasi |
|---|---|---|
| AppBar | judul diakhiri NIM | `Pelacak Pengeluaran Pribadi - 20240801110` |
| Layout data | GridView 2 kolom | `crossAxisCount: 2` |
| Tema | Indigo | `Colors.indigo` (Material 3) |
| Bahasa awal | Indonesia | locale default `id` |
| Data POST | NIM di judul | `"Makan siang [NIM 20240801110]"` |

Semua aturan diturunkan dari satu konstanta: `AppConfig.nim` di `lib/config/app_config.dart`.

## 2. Lima halaman inti

| # | Halaman | Isi |
|---|---|---|
| 1 | Splash | Identitas mahasiswa (nama, NIM, kelas) + tombol **Mulai Mencatat** |
| 2 | Daftar Pengeluaran | Kartu **Total Pengeluaran** + GridView 2 kolom + tombol hapus |
| 3 | Tambah Pengeluaran | Form nama & nominal, tombol **Ambil Titik Lokasi** (LBS) |
| 4 | Detail Pengeluaran | Nominal, koordinat, ID data, tombol hapus |
| 5 | Laporan & Pengaturan | Rekap, pengubah bahasa ID/EN, Mode Gelap, profil mahasiswa |

## 3. REST API

Base URL: `https://jsonplaceholder.typicode.com/posts`

| Operasi | Endpoint | Catatan |
|---|---|---|
| GET | `/posts?_limit=5` | 5 data awal; `amount` simulasi `id * 10000` |
| POST | `/posts` | Payload memuat `title` + NIM |
| DELETE | `/posts/{id}` | Dipanggil dari tombol hapus |

```json
{
  "title": "Makan siang [NIM 20240801110]",
  "amount": 45000,
  "latitude": -6.1745,
  "longitude": 106.7897,
  "userId": 1
}
```

## 4. Fitur pendukung

- **Local JSON** — data disimpan di `expenses.json` (`path_provider`), web memakai stub sesi.
- **LBS** — `geolocator`; jika izin ditolak/timeout memakai fallback koordinat kampus.
- **i18n** — `l10n.yaml` + `app_id.arb` / `app_en.arb`, seluruh label UI ikut berubah.
- **Theme** — `light()` dan `dark()` Material 3, switch Mode Gelap di AppBar.

## 5. Screenshot program

| 1. Splash | 2. Daftar Pengeluaran (GridView 2 kolom) |
|---|---|
| ![Splash](docs/screenshots/01-splash.png) | ![Home](docs/screenshots/02-home-light.png) |

| 3. Tambah Pengeluaran (form + LBS) | 4. Detail Pengeluaran |
|---|---|
| ![Tambah](docs/screenshots/03-add-form.png) | ![Detail](docs/screenshots/04-detail.png) |

| 5. Laporan & Pengaturan (ID) | 5b. Laporan & Pengaturan (EN) |
|---|---|
| ![Laporan](docs/screenshots/05-report.png) | ![Laporan EN](docs/screenshots/06-report-en.png) |

**Mode Gelap:**

![Home Dark](docs/screenshots/07-home-dark.png)

## 6. Cara menjalankan & pengujian

```bash
flutter pub get
flutter run                  # jalan di emulator/HP
flutter test                 # 14 test
flutter build apk --release  # build APK
```

Hasil terakhir:

```
$ flutter analyze
No issues found!

$ flutter test
00:06 +14: All tests passed!
```

## 7. Struktur singkat

```
lib/
├── config/app_config.dart     # NIM & identitas
├── l10n/                      # app_id.arb, app_en.arb
├── models/expense.dart        # model + fromJson/toJson
├── screens/                   # 5 halaman inti
├── services/                  # api_service, json_file_store, location_service
├── state/                     # ExpenseController, SettingsController
├── theme/app_theme.dart
└── main.dart
test/                          # unit test model, logika, widget test
docs/screenshots/              # bukti screenshot
docs/laporan/                  # laporan PDF
release/                       # app-release.apk
```

Laporan PDF: `docs/laporan/Laporan-Ujian-Praktikum-Paket-2-20240801110.pdf`
