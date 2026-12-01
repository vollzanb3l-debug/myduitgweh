<div align="center">

<img src="assets/icons/app_icon.png" alt="MyDuitGweh Logo" width="88" />

# MyDuitGweh

**Aplikasi pencatat keuangan pribadi 100% offline untuk Android — ringkas, privat, dan bergaya Neo-Brutalisme.**

<p>
  <a href="https://github.com/vollzanb3l-debug/myduitgweh/releases">
    <img src="https://img.shields.io/badge/Versi-v1.1.0-FACC15?style=for-the-badge&logo=tag&logoColor=141414&labelColor=141414" alt="Versi v1.1.0" />
  </a>
  <img src="https://img.shields.io/badge/Platform-Android-34D399?style=for-the-badge&logo=android&logoColor=141414&labelColor=141414" alt="Android" />
  <img src="https://img.shields.io/badge/Flutter-Dart_3-4D96FF?style=for-the-badge&logo=flutter&logoColor=ffffff&labelColor=141414" alt="Flutter" />
  <a href="https://github.com/vollzanb3l-debug/myduitgweh/actions/workflows/build_apk.yml">
    <img src="https://img.shields.io/github/actions/workflow/status/vollzanb3l-debug/myduitgweh/build_apk.yml?style=for-the-badge&label=Build&labelColor=141414" alt="Build Status" />
  </a>
</p>

<br />

<p>
  <a href="https://github.com/vollzanb3l-debug/myduitgweh/releases/latest">
    <img src="https://img.shields.io/badge/Download_APK-v1.1.0-FACC15?style=for-the-badge&logo=android&logoColor=141414&labelColor=141414" height="38" alt="Download APK v1.1.0" />
  </a>
  &nbsp;
  <a href="https://github.com/vollzanb3l-debug/myduitgweh/actions/workflows/build_apk.yml">
    <img src="https://img.shields.io/badge/Build_Terbaru-GitHub_Actions-4D96FF?style=for-the-badge&logo=githubactions&logoColor=ffffff&labelColor=141414" height="38" alt="Build Terbaru" />
  </a>
</p>

<p>
  <a href="#fitur-utama">Fitur</a> •
  <a href="#unduh--rilis">Unduh</a> •
  <a href="#tech-stack">Tech Stack</a> •
  <a href="#menjalankan-secara-lokal">Instalasi Dev</a> •
  <a href="CHANGELOG.md">Changelog</a>
</p>

</div>

---

## Ringkasan

**MyDuitGweh** dirancang sebagai pencatat keuangan harian yang sederhana tanpa konsep dompet perbankan yang rumit. Seluruh data tersimpan langsung di perangkat menggunakan SQLite lokal — tanpa akun, tanpa iklan, dan tanpa koneksi internet.

Mulai **v1.1.0**, antarmuka mengusung gaya visual **Neo-Brutalisme** (pola *dot-grid*, border tegas, warna cerah berkontras tinggi) dengan dukungan penuh **Mode Terang** dan **Mode Gelap**.

---

## Fitur Utama

| Modul | Deskripsi |
| :--- | :--- |
| **4 Kategori Duit** | Pemisahan rapi untuk **Duit Utama**, **Duit Saldo**, **Duit Tabungan**, dan **Duit Pencapaian** (target impian). |
| **Catat Cepat Tanpa Akun** | Tambah pemasukan & pengeluaran langsung dengan nominal, kategori berwarna, tanggal, dan catatan opsional. |
| **Riwayat Lintas Periode** | Navigasi bebas antar periode (**Harian**, **Mingguan**, **Bulanan**, **Semua**), lengkap dengan hapus atomik & penyesuaian saldo otomatis. |
| **Statistik Interaktif** | Grafik tren 7 hari, *Donut Chart* proporsi kategori, *Bar Chart* arus kas masuk vs keluar, dan daftar pengeluaran terbesar. |
| **Privasi & Keamanan** | Kunci aplikasi dengan **PIN 4 digit**, 2 pertanyaan pemulihan terenkripsi, serta fitur **Sembunyikan Saldo (`Rp ••••••`)** per Duit. |
| **Backup & Restore** | Ekspor & impor seluruh data ke berkas `.json` lokal dengan sistem migrasi versi otomatis agar data lama tetap aman. |

---

## Unduh & Rilis

| Versi | Tanggal Rilis | Format Data | Unduhan |
| :--- | :--- | :--- | :--- |
| **`v1.1.0`** *(Terbaru)* | 2026-12-01 | DB `v7` • Backup `v3` | [GitHub Releases](https://github.com/vollzanb3l-debug/myduitgweh/releases/latest) • [Actions APK](https://github.com/vollzanb3l-debug/myduitgweh/actions/workflows/build_apk.yml) |
| `v1.0.2` | 2026-11-09 | DB `v7` • Backup `v3` | [Tag v1.0.2](https://github.com/vollzanb3l-debug/myduitgweh/releases/tag/v1.0.2) |
| `v1.0.1` | 2026-11-09 | DB `v6` • Backup `v3` | [Tag v1.0.1](https://github.com/vollzanb3l-debug/myduitgweh/releases/tag/v1.0.1) |

> **Catatan Instalasi Android:**
> Untuk mayoritas HP Android modern (64-bit), pilih berkas `app-arm64-v8a-release.apk` agar ukuran lebih ringan. Lihat rincian perubahan lengkap di [`CHANGELOG.md`](CHANGELOG.md).

---

## Tech Stack

- **Framework:** Flutter (Dart 3)
- **State Management:** `flutter_riverpod`
- **Database Lokal:** `drift` (SQLite) & `shared_preferences`
- **Keamanan:** `flutter_secure_storage` & `crypto`
- **Routing & Grafik:** `go_router`, `fl_chart`, `google_fonts`, `intl`

---

## Struktur Proyek

```text
lib/
├── main.dart & app.dart        # Entry point, tema, dan konfigurasi router
├── core/                       # Tema Neo-Brutalisme, konstanta, utilitas, service backup/PIN, & widget inti
├── data/                       # Skema Drift SQLite, model data, & repositori
└── features/                   # Layar berbasis fitur (home, transactions, wallets, statistics, settings, security, onboarding)
test/                           # 79+ unit, widget, migrasi backup, & regression tests
docs/                           # Checklist QA manual sebelum rilis
```

---

## Menjalankan Secara Lokal

Pastikan **Flutter SDK (`>= 3.16.0`)** sudah terpasang di perangkat Anda.

```bash
# 1. Clone repositori
git clone https://github.com/vollzanb3l-debug/myduitgweh.git
cd myduitgweh

# 2. Pasang dependensi
flutter pub get

# 3. Jalankan uji otomatis & analisis kode
flutter analyze
flutter test

# 4. Jalankan aplikasi atau build APK ringan per arsitektur
flutter run
flutter build apk --split-per-abi --release
```

Hasil APK release tersedia di `build/app/outputs/flutter-apk/`.

---

<div align="center">

Dibuat oleh **[Vollzanbel](https://github.com/vollzanb3l-debug)** • Proyek independen 100% offline.

</div>
