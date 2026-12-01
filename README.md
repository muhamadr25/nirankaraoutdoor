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
| <img width="220" alt="Splash Screen" src="[https://github.com/user-attachments/assets/9355a910-a65b-4ee2-9bb5-a54dd7749e47](https://github.com/user-attachments/assets/9355a910-a65b-4ee2-9bb5-a54dd7749e47)" /> | <img width="220" alt="Login" src="[https://github.com/user-attachments/assets/639160f3-4743-4dcc-b04f-1724ff9f9c34](https://github.com/user-attachments/assets/639160f3-4743-4dcc-b04f-1724ff9f9c34)" /> | <img width="220" alt="Register" src="[https://github.com/user-attachments/assets/7d20dd6c-654b-4e33-9701-2c4063d74b94](https://github.com/user-attachments/assets/7d20dd6c-654b-4e33-9701-2c4063d74b94)" /> | <img width="220" alt="Katalog" src="[https://github.com/user-attachments/assets/df87df72-68a1-4d06-a484-eca55c82d686](https://github.com/user-attachments/assets/df87df72-68a1-4d06-a484-eca55c82d686)" /> |

| Detail Perlengkapan | Asisten AI (Input) | Asisten AI (Rekomendasi) | Profil & About |
| :---: | :---: | :---: | :---: |
| <img width="220" alt="Detail Produk" src="[https://github.com/user-attachments/assets/dcae9cd1-fca1-4257-955f-de076564e435](https://github.com/user-attachments/assets/dcae9cd1-fca1-4257-955f-de076564e435)" /> | <img width="220" alt="Chat AI Input" src="[https://github.com/user-attachments/assets/a4e88d5b-283c-4b58-821b-d96e9753c85a](https://github.com/user-attachments/assets/a4e88d5b-283c-4b58-821b-d96e9753c85a)" /> | <img width="220" alt="Chat AI Output" src="link_gambar_ai_output" /> | <img width="220" alt="Profil About" src="[https://github.com/user-attachments/assets/45898027-ae6e-4990-bfee-1421394b19f0](https://github.com/user-attachments/assets/45898027-ae6e-4990-bfee-1421394b19f0)" /> |

---

## ⚠️ Penting: Konfigurasi Environment (`.env`) Sebelum Menjalankan Aplikasi

Demi menjaga keamanan kredensial, **file `.env` yang berisi API Key Google Gemini tidak disertakan** di dalam repositori publik ini. Sebelum menjalankan aplikasi (`flutter run`), ikuti langkah berikut:

1. Buka **[Google AI Studio](https://aistudio.google.com/apikey)** dan buat API Key gratis Anda.
2. Salin atau ubah nama file **`.env.example`** di direktori utama proyek menjadi **`.env`**.
3. Isi variabel `GEMINI_API_KEY` di dalam file `.env` dengan kunci milik Anda:
   ```env
   GEMINI_API_KEY=MASUKKAN_API_KEY_GEMINI_ANDA









   
