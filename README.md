#  Kuiz Provider & State Management (Tugas Pemrograman Mobile)


## 
Studi Kasus yang Diimplementasikan


### 1. Kalkulator Sederhana (Menggunakan `setState`)

* **Tujuan:** Mendemonstrasikan State Management lokal menggunakan `setState()`.
* **Fitur:** Input dua angka, tombol operasi (Tambah, Kurang, Kali, Bagi), dan menampilkan hasil secara langsung.
<img width="1281" height="560" alt="Screenshot 2025-12-01 205048" src="https://github.com/user-attachments/assets/faa3f3d3-5eab-45f1-a52d-83f88f79d900" />

### 2. Simulasi Autentikasi (Menggunakan `Provider`)

* **Tujuan:** Menggunakan `Provider` untuk berbagi data state secara global antar widget.
* **Fitur:**
    * Simulasi Login: Menyimpan nama pengguna ke dalam `Provider`.
    * Halaman Home: Menampilkan nama pengguna yang diambil dari `Provider`.
    * Tombol Logout: Membersihkan state dari `Provider`.
      <img width="1274" height="975" alt="Screenshot 2025-12-01 205031" src="https://github.com/user-attachments/assets/986fd58f-8098-416a-8363-5650092bc537" />


### 3. Keranjang Belanja (Studi Kasus Lanjutan dengan `Provider`)

* **Tujuan:** Mengimplementasikan `Provider` pada studi kasus yang lebih kompleks (aplikasi e-commerce).
* **Fitur:**
    * List barang dengan tombol "Tambah ke Cart".
    * **Tampilan Dinamis:** Jumlah item di Cart ditampilkan di `AppBar`, diperbarui secara *real-time* melalui `Provider`.
<img width="1296" height="639" alt="Screenshot 2025-12-01 205103" src="https://github.com/user-attachments/assets/f391c612-143d-483d-ad08-ef7cec57a77d" />

---

## 🚀 Cara Menjalankan Proyek

1.  **Clone Repositori:**
    ```bash
    git clone [https://github.com/roniiku81/kuiz-provider.git](https://github.com/roniiku81/kuiz-provider.git)
    ```
2.  **Install Dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run Aplikasi:**
    ```bash
    flutter run
    ```
