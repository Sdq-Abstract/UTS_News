# AHO News

Aplikasi berita mobile sederhana yang dibuat dengan **Flutter** sebagai tugas Ujian Tengah Semester (UTS). Aplikasi ini terdiri dari satu halaman utama (single screen) dan menggunakan data dummy, tanpa API maupun database.

## Fitur

- **Filter kategori**: All, Politics, Sports, Technology, Business, dan Health.
- **Pencarian berita**: cari berdasarkan judul lewat ikon pencarian di header.
- **Bookmark**: tandai berita favorit dengan ikon bookmark.
- **Read more**: tombol di setiap berita untuk membuka modal berisi gambar, kategori, judul, author, waktu, dan isi berita lengkap.
- **Berita utama**: berita pertama ditampilkan sebagai kartu besar, sisanya di bagian *Latest News*.
- **Tampilan kosong**: muncul pesan "No news found" jika hasil filter atau pencarian tidak ada.

## Widget Flutter yang Digunakan

| Widget | Digunakan di |
|---|---|
| `Container` | Dekorasi gradasi, tombol bookmark, garis penanda modal |
| `Row` dan `Column` | Susunan header, kartu berita, dan isi modal |
| `Stack` dan `Positioned` | Teks dan tombol di atas gambar pada kartu berita utama |
| `Expanded` | Teks berita mengisi sisa lebar, dan daftar berita mengisi sisa tinggi layar |
| `ListView` | Daftar berita dan daftar kategori yang bisa digeser ke samping |
| `Image` | Gambar berita (`Image.network`) |
| `Card` | Item berita pada bagian *Latest News* |
| `Text` | Seluruh teks aplikasi |
| `showModalBottomSheet` dan `DraggableScrollableSheet` | Modal berita lengkap |

## Arsitektur dan State Management

Kode dipisah berdasarkan tanggung jawabnya (*Separation of Concerns*) dan state dikelola dengan **Provider**.

```
lib/
├── core/
│   └── app_colors.dart            # warna aplikasi
├── data/
│   └── dummy_news.dart            # data dummy dan daftar kategori
├── models/
│   └── news.dart                  # model News
├── providers/
│   └── news_provider.dart         # state: kategori, pencarian, bookmark
├── pages/
│   └── home_page.dart             # halaman utama
├── widgets/
│   ├── category_chips.dart        # filter kategori
│   ├── featured_news_card.dart    # kartu berita utama
│   ├── news_list_item.dart        # item berita
│   ├── news_detail_sheet.dart     # modal berita lengkap
│   ├── favorite_button.dart       # tombol bookmark
│   └── news_image.dart            # gambar dengan loading dan error
└── main.dart
```

Alur data:

```
HomePage → NewsProvider → dummy_news (List<News>)
```

`HomePage` hanya menampilkan data. Logika filter dan pencarian berada di `NewsProvider`, sehingga widget tidak berisi logika bisnis.

## Cara Menjalankan

### Prasyarat

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- VS Code atau Android Studio
- Emulator, HP Android dengan USB debugging, atau Chrome
- Koneksi internet (gambar dimuat dari `picsum.photos`)

### Langkah

1. Clone repository:
   ```bash
   git clone https://github.com/Sdq-Abstract/UTS_News.git
   cd UTS_News
   ```
2. Pasang dependensi:
   ```bash
   flutter pub get
   ```
3. Cek perangkat yang tersedia:
   ```bash
   flutter devices
   ```
4. Jalankan aplikasi:
   ```bash
   flutter run
   ```

## Dependensi

- [`provider`](https://pub.dev/packages/provider) untuk state management

## Catatan

- Semua berita, nama author, dan isi berita adalah **data fiktif** untuk keperluan tugas.
- Aplikasi sengaja dibuat satu halaman. Detail berita ditampilkan dalam modal, bukan halaman baru.

## Pembuat

Dibuat oleh **Ibnu Rasyid** sebagai tugas UTS.
