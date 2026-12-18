# Laporan Audit Twelve-Factor App — `bad_app.py`

**Kelompok:** 

- John Tjandra Utomo | 103072400023
- Lilo Wahyu Rachmadani | 103072400126
- Ivan Radithya Tanaya Ardianto | 103072430005
- I Made Sudiarte | 103072400044

## Factor I — Codebase

**Temuan:** 

- DATABASE_URL, PAYMENT_API_KEY, dan LOG_PATH pda app/bad_app.py masih di-hardcode untuk environment tertentu (mencampur kredensial production sk_live_... dengan path lokal /Users/developer-a/...), kode ini tidak bisa di-deploy ke banyak environment tanpa mengedit kodenya terlebih dahulu.

**Perbaikan:** 

- Menggunakan satu codebase yang dikelola melalui version control Git untuk seluruh environment. Memindahkan DATABASE_URL, PAYMENT_API_KEY, dan endpoint pembayaran ke environment variable menggunakan os.getenv(), serta menghapus ketergantungan terhadap LOG_PATH dengan menggunakan stdout.

## Factor II — Dependencies

**Temuan:**

- Pada app/bad_app.py terdapat import library request (`import requests`), menggunakan paket `requests` untuk mengirim notifikasi pembayaran, tetapi tidak mencantumkan paket dan versinya dalam daftar dependensi. Di laptop pengembang, impor bisa berhasil karena `requests` sudah terpasang untuk proyek lain. Di komputer anggota yang baru memasang Python, program akan berhenti pada baris impor jika paket tersebut belum tersedia.

**Perbaikan:** 

- Cantumkan `requests` dan empat paket pendukungnya di `requirements.txt` dengan versi yang dikunci. Buat lingkungan virtual menggunakan `python -m venv .venv`. Setelah mengaktifkannya, jalankan `python -m pip install -r requirements.txt` agar aplikasi menggunakan paket khusus proyek ini.

## Factor III — Config

**Temuan 1:** Pada app/bad_app.py kredensial database, host, dan API key production ditulis langsung di dalam kode sumber. Ini sangat berisiko bocor jika kode di-commit ke Git.
**Perbaikan 1:** Memindahkan kredensial database, host, dan API key dari kode sumber ke environment variable menggunakan os.getenv(). Dengan demikian, konfigurasi dapat diatur sesuai environment masing-masing tanpa mengubah kode sumber. Selain itu, menambahkan .env ke dalam .gitignore agar kredensial tidak ikut terunggah ke repositori Git serta menghindari pencetakan informasi sensitif pada log.

**Temuan 2:** `LOG_PATH = "/Users/developer-a/foodgo/logs/app.log"` ini mengarah ke folder lokal spesifik milik satu orang, sehingga aplikasi tidak portabel dan akan error saat dijalankan dikomputer lainnya karena tidak menemukan lokasi yang ditentukan oleh LOG_PATH
**Perbaikan 2:** Menghapus variabel LOG_PATH dan mengubah fungsi catat_log() agar menggunakan stdout melalui print(pesan, flush=True).

## Ringkasan Perubahan di `fixed_app.py`

[Daftar singkat semua perubahan dibanding `bad_app.py`]

- Menambahkan modul os untuk membaca konfigurasi dari environment variable.
- Memindahkan DATABASE_URL, PAYMENT_API_KEY, dan endpoint pembayaran (PAYMENT_API_URL) ke environment variable menggunakan os.getenv().
- Menambahkan fungsi baca_env() untuk memastikan konfigurasi yang diperlukan sudah terisi.
- Menghapus variabel `LOG_PATH`yang bergantung pada direktori lokal pengembang.
- Mengubah fungsi catat_log() agar menggunakan stdout melalui print(pesan, flush=True).
- Menghapus `DATABASE_URL`untuk mencegah kebocoran kredensial.
- Mendeklarasikan dan mengunci versi dependensi dalam requirements.txt agar konsisten di setiap environment.
