# ⛺ Nirankara Outdoor (`nirankara_outdoor`)

Aplikasi mobile berbasis **Flutter** untuk penyewaan perlengkapan camping dan kegiatan alam bebas di Kabupaten Garut. Aplikasi ini memadukan katalog peralatan outdoor interaktif dengan fitur asisten rekomendasi perlengkapan berbasis kecerdasan buatan (**Google Gemini AI**).

---

## Identitas Pengembang

| Keterangan | Detail |
| :--- | :--- |
| **Nama** | Muhamad Roprop Al Muntaha |
| **NIM / NPM** | 24552011040 |
| **Kelas** | TIF RM 24A |
| **Mata Kuliah** | Pemrograman Mobile II |
| **Dosen Pengampu** | Nova Agustina, S.T., M.Kom. |

---

## Fitur Utama Aplikasi

- **Alur Autentikasi Lokal (SplashScreen, Login & Register):** Tampilan pembuka bertema gradasi hijau olive khas Nirankara Outdoor yang terhubung ke halaman masuk dan pendaftaran akun pengguna.
- **Katalog Perlengkapan (`GridView` + Filter & Pencarian):** Daftar peralatan camping (tenda, cooking set, kompor kotak, carrier, sepatu gunung, gas portable) lengkap dengan pencarian kata kunci, filter kategori, dan halaman detail spesifikasi produk.
- **Asisten Camping AI (`google_generative_ai`):** Pengguna dapat berkonsultasi mengenai rencana camping (jumlah orang, durasi, dan lokasi tujuan), dan Gemini AI akan memberikan rekomendasi daftar alat yang perlu disewa.
- **Navigasi Bawah & Tentang Aplikasi (`BottomNavigationBar`):** Perpindahan mulus antar menu Katalog, Asisten AI, serta halaman Profil & About yang memuat hak cipta pengembang dan tombol keluar sesi.

---

## Tampilan Aplikasi (Screenshots)

| Splash Screen | Halaman Login | Halaman Register | Katalog Alat (GridView) |
| :---: | :---: | :---: | :---: |
| <img width="220" alt="Splash Screen" src="assets/screenshots/splash.png" /> | <img width="220" alt="Login" src="assets/screenshots/login.png" /> | <img width="220" alt="Register" src="assets/screenshots/register.png" /> | <img width="220" alt="Katalog" src="assets/screenshots/katalog.png" /> |

| Detail Perlengkapan | Asisten AI (Input) | Asisten AI (Rekomendasi) | Profil & About |
| :---: | :---: | :---: | :---: |
| <img width="220" alt="Detail Produk" src="assets/screenshots/detail.png" /> | <img width="220" alt="Chat AI Input" src="assets/screenshots/ai_input.png" /> | <img width="220" alt="Chat AI Output" src="assets/screenshots/ai_output.png" /> | <img width="220" alt="Profil About" src="assets/screenshots/about.png" /> |

---

## ⚠️ Penting: Konfigurasi Environment (`.env`) Sebelum Menjalankan Aplikasi

Demi menjaga keamanan kredensial, **file `.env` yang berisi API Key Google Gemini tidak disertakan** di dalam repositori publik ini. Sebelum menjalankan aplikasi (`flutter run`), ikuti langkah berikut:

1. Buka **[Google AI Studio](https://aistudio.google.com/apikey)** dan buat API Key gratis Anda.
2. Salin atau ubah nama file **`.env.example`** di direktori utama proyek menjadi **`.env`**.
3. Isi variabel `GEMINI_API_KEY` di dalam file `.env` dengan kunci milik Anda:
   ```env
   GEMINI_API_KEY=MASUKKAN_API_KEY_GEMINI_ANDA









   
