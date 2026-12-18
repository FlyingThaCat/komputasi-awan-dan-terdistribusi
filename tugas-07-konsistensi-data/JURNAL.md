# Jurnal Proses — Tugas 7

## Diskusi pemilihan model konsistensi
### Argumen yang Dipertimbangkan

- Sequential Consistency memastikan seluruh replika memiliki urutan operasi yang konsisten, tetapi membutuhkan koordinasi tambahan yang dapat meningkatkan waktu respons sistem.
- Eventual Consistency memungkinkan proses replikasi berjalan secara bertahap sehingga saldo antarserver dapat berbeda untuk sementara waktu.
- Perbedaan saldo antara server Jakarta dan Bandung dapat menyebabkan transaksi pelanggan ditolak meskipun pelanggan sudah melakukan top-up.
- Data saldo e-wallet membutuhkan tingkat konsistensi yang lebih tinggi karena berkaitan dengan transaksi keuangan dan kepercayaan pelanggan.

### Kesimpulan Akhir dan Alasan

- Pertimbangkan apakah Eventual Consistency saja sudah cukup untuk transaksi e-wallet FoodGo.
- Pertimbangkan penggunaan Read-Your-Writes agar pelanggan dapat melihat hasil top-up miliknya meskipun mengakses server yang berbeda.
- Jelaskan bagaimana pemilihan model konsistensi tersebut memengaruhi keakuratan saldo, waktu respons, dan pengalaman pelanggan.
- Pertimbangkan juga mekanisme transaksi atomik untuk mencegah penggunaan saldo yang sama secara bersamaan.


## Simulasi (jika dikerjakan)
### Skenario Naif
- Pelanggan melakukan top-up melalui server Jakarta.
- Proses replikasi menuju server Bandung mengalami keterlambatan.
- Pelanggan melakukan pengecekan saldo melalui server Bandung.
- Catat saldo yang ditampilkan sebelum dan sesudah replikasi selesai.

### Skenario Read-Your-Writes
- Pelanggan melakukan top-up melalui server Jakarta.
- Sistem mencatat versi terakhir dari perubahan saldo pelanggan.
- Server Bandung memeriksa apakah versi data yang dimiliki sudah sesuai dengan versi terakhir pelanggan.
- Catat hasil pembacaan saldo dan bandingkan dengan skenario naif.

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| 20 November 2026 | ChatGPT | Apa perbedaan Sequential Consistency dan Eventual Consistency? | Sequential Consistency menjamin urutan operasi yang konsisten, sedangkan Eventual Consistency memungkinkan perbedaan data sementara hingga proses replikasi selesai. | Membandingkan karakteristik kedua model berdasarkan kebutuhan konsistensi saldo e-wallet FoodGo. |
| 20 November 2026 | ChatGPT | Mengapa keterlambatan replikasi dapat menyebabkan perbedaan data antarserver? | Keterlambatan replikasi menyebabkan perubahan data pada satu server belum diterima oleh server lainnya sehingga pembacaan dapat menghasilkan data lama. | Menghubungkan konsep keterlambatan replikasi dengan perbedaan saldo antara server Jakarta dan Bandung. |
| 20 November 2026 | ChatGPT | Bagaimana konsep Read-Your-Writes dalam sistem terdistribusi? | Read-Your-Writes menjamin pengguna dapat membaca hasil perubahan data yang sebelumnya dilakukan sendiri meskipun berpindah replika. | Memahami mekanisme pembacaan saldo setelah pelanggan melakukan top-up melalui server yang berbeda. |
| 20 November 2026 | ChatGPT | Apa dampak inkonsistensi data dalam aplikasi transaksi keuangan? | Inkonsistensi data dapat menyebabkan penolakan transaksi, kesalahan informasi saldo, kerugian finansial, dan penurunan kepercayaan pengguna. | Mengaitkan dampak inkonsistensi data dengan risiko bisnis dan pengalaman pelanggan FoodGo. |
