# Jurnal Proses — Tugas 13

## Proses audit

- Pelanggaran yang ditemukan pertama kali vs yang baru ketemu setelah diskusi ulang:

  - Pelanggaran yang ditemukan pertama kali : kredensial database, host, dan API key production ditulis langsung di dalam kode sumber.
  - yang baru ketemu setelah diskusi ulang : `LOG_PATH = "/Users/developer-a/foodgo/logs/app.log"`yang jika aplikasi dijalankan dikomputer lain akan menyebabkan error karena lokasi yang ditunjukan 		variabel LOG_PATH tidak ditemukan

## Proses perbaikan

- Kendala saat membuat `fixed_app.py`: Menentukan cara memindahkan kredensial dan konfigurasi yang sebelumnya di-hardcode ke environment variable, memastikan konfigurasi yang diperlukan sudah terisi, serta mengatasi ketergantungan terhadap path lokal agar aplikasi dapat dijalankan di komputer lain.

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal    | Tool AI | Prompt yang diberikan                                                               | Ringkasan saran/ide AI                                                                                                                                                                                                                                                                       | Bagaimana diolah jadi tulisan/kode sendiri                                                                                                                         |
| ---------- | ------- | ----------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| 18/12/2026 | Gemini  | jelaskan 3 faktor berikut dan berikan contohnya, codebase, dependencies, dan config | Tiga faktor tersebut ( **Codebase** ,  **Dependencies** , dan  **Config** ) adalah tiga prinsip pertama dari metodologi **The Twelve-Factor App** — standar yang umum digunakan untuk membangun aplikasi web modern yang mudah di-deploy, dikelola, dan diskalakan. | memahami tiga faktor yang sudah dijelaskan, kemudian mencari kesalahan yang ada pada kode app/bad_app.py dengan menyesuaikan penjelasan dari tiga faktor tersebut. |
