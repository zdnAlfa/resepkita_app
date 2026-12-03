# ResepKita — Katalog Resep Masakan

**Proyek Akhir Mandiri (Capstone) — Bootcamp Flutter SMK Sanbercode**

Aplikasi mobile katalog resep masakan dunia yang dibangun dari nol sebagai tugas
akhir individu setelah menyelesaikan 12 sesi bootcamp Flutter Sanbercode.
Proyek ini menjadi bukti penguasaan materi: **GetX CLI & arsitektur MVVM,
validasi form, Dio REST API, AuthMiddleware (route guard), Firebase
Authentication, Cloud Firestore, dan build release APK**.

## Identitas Peserta

- **Nama Lengkap:** Muhammad Zaidan Alfarizi
- **Asal Sekolah / Kelas:** [SMK-IT AS-SYIFA / Kelas XI RPL]
- **Tema & REST API:** Opsi 1 — ResepKita (TheMealDB Public API)
- **Sifat Pengerjaan:** 100% individu, proyek baru (bukan reuse repo latihan)

## Tentang Aplikasi

ResepKita memungkinkan pengguna menjelajahi katalog resep dari TheMealDB,
mencari resep berdasarkan nama, menyaring berdasarkan kategori, membaca
detail resep (kategori, area asal, dan langkah memasak), serta menyimpan
rencana menu beserta catatan pribadi ke akun masing-masing. Data catatan
tersimpan real-time di Cloud Firestore dan terisolasi per akun (UID).

## Sumber Data (REST API Publik, Keyless)

Base URL: `https://www.themealdb.com/api/json/v1/1`

| Kebutuhan | Endpoint |
|---|---|
| Daftar awal | `GET /search.php?s=` |
| Cari resep | `GET /search.php?s={query}` |
| Daftar kategori | `GET /categories.php` |
| Filter kategori | `GET /filter.php?c={kategori}` |
| Detail resep | `GET /lookup.php?i={id}` |

API ini gratis, legal, tanpa API key dan tanpa kartu kredit.

## Tautan Penting

- **Wireframe UI/UX:** [docs/wireframe/](https://github.com/zdnAlfa/resepkita_app/tree/main/docs/wireframe)
- **Unduh APK Rilis:** [link menyusul — rilis Hari 6 via branch chore/release-apk]

## Fitur Wajib yang Diimplementasikan

- [x] Wireframe & alur UI/UX (5 layar + panah navigasi)
- [x] Struktur GetX MVVM (core, data, modules, routes)
- [x] Login & Register (validasi form real-time + Firebase Auth)
- [x] Home (Dio REST API, state loading, error handling + retry, pencarian)
- [x] Detail item + AuthMiddleware route guard
- [x] Catatan/Tersimpan akun (Cloud Firestore real-time Create/Read/Delete + Logout)
- [ ] Custom nama aplikasi, launcher icon, & release APK (`--split-per-abi`) — target Hari 6

## Fitur Bonus Opsional yang Diambil

- [x] Filter Kategori (+5): chip kategori reaktif, sinkron dengan pencarian
- [ ] Offline Storage / Cache Hive CE (+5)
- [X ] Dark Mode & Light Mode dengan SharedPreferences (+5)