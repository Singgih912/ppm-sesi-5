# NusaEvent Hub (`tugas_sesi_5`)

Aplikasi mobile berbasis **Flutter (Material 3)** untuk menampilkan daftar seminar & workshop teknologi, galeri poster, denah venue interaktif, serta sistem pendaftaran dan pengelolaan tiket peserta. Proyek ini disusun untuk memenuhi tugas mata kuliah **Pemrograman Perangkat Mobile (IF31033) – Sesi 5**.

---

## Identitas Mahasiswa

- **Nama Lengkap:** Restu Singgih
- **NIM:** `20240040244`
- **Kelas / Angkatan:** TI24D
- **Mata Kuliah:** Pemrograman Perangkat Mobile (Sesi 5)
- **Program Studi:** Teknik Informatika – Universitas Nusa Putra

---

## Fitur Utama

1. **Seminar & Workshop (`ListView.separated` + `InkWell` + Filter Kategori)**
   - Menampilkan daftar seminar lengkap dengan topik, pembicara, jadwal, lokasi ruangan, biaya, dan sisa kuota kursi.
   - Mendukung penyaringan kategori cepat (`All`, `AI`, `Mobile`, `IoT`, `Cybersecurity`) melalui `FilterChip` maupun `FilterBottomSheet` (`ChoiceChip`).
2. **Galeri Poster & Denah Venue (`GridView.builder` + `InteractiveViewer`)**
   - Menampilkan kartu poster seminar dalam tata letak grid 2 kolom yang interaktif.
   - Menyediakan denah ruangan **NusaEvent Hub** yang dapat digeser (*pan*), diperbesar/diperkecil (*pinch-to-zoom*), serta dikembalikan ke ukuran awal menggunakan tombol *Reset Zoom*.
3. **Formulir Pendaftaran Tiket (`GlobalKey<FormState>` + `showDatePicker()`)**
   - Validasi input untuk Nama Lengkap, NIM/Identitas, Email aktif, dan Nomor WhatsApp.
   - Mendukung pemilihan tipe peserta (`DropdownButtonFormField`), tanggal kehadiran (`showDatePicker`), paket seminar kit (`RadioGroup` & `RadioListTile`), input donasi sukarela, serta persetujuan tata tertib (`CheckboxListTile`).
   - Menampilkan indikator loading saat proses pengiriman dan notifikasi `SnackBar` setelah tiket berhasil diterbitkan.
4. **Tiket Terdaftar (`Dismissible` + `AlertDialog`)**
   - Menampilkan e-ticket aktif lengkap dengan kode tiket, rincian peserta, dan badge jumlah tiket pada `NavigationBar`.
   - Mendukung pembatalan tiket dengan menggeser kartu ke kiri (*swipe-to-dismiss*) disertai dialog konfirmasi `AlertDialog`.

---

## Struktur Folder

```text
lib/
├── models/
│   ├── event_item.dart
│   └── registration_ticket.dart
├── data/
│   └── sample_events.dart
├── widgets/
│   ├── event_card.dart
│   ├── filter_bottom_sheet.dart
│   └── venue_map_viewer.dart
├── screens/
│   ├── home_events_screen.dart
│   ├── event_registration_screen.dart
│   └── registered_tickets_screen.dart
└── main.dart