# Jurnal Proses — Tugas 6

## Implementasi find_successor

- Kesalahan pertama yang ditemui (mis. lupa wrap-around di ring): penulisan sintax *wrap-around*, yaitu `sorted(self.nodes.keys[0]())`, sehingga program mengalami error ketika nilai hash key lebih besar daripada nilai hash seluruh node dalam ring.
- Cara memperbaikinya: menggantinya menjadi `return min(self.nodes)` agar pencarian kembali ke node dengan nilai hash terkecil.

## Skenario join/leave

- Hasil sebelum & sesudah node baru bergabung:

  ![1797426321708](<bukti\output sebelum dan sesudah node baru bergabung.png>)
- Hasil sebelum & sesudah node keluar:

  ![1797426341143](<bukti\hasil setelah node keluar.png>)

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| 24/11/2026 | Gemini | Bagaimana konsep umum Consistent Hashing/Chord? | Consistent Hashing adalah teknik distribusi data dalam sistem terdistribusi yang memetakan node (server) dan key (data) ke dalam ruang alamat berbentuk lingkaran (hash ring) agar perubahan jumlah server tidak memicu perpindahan data besar-besaran. Chord adalah protokol Peer-to-Peer (P2P) berbasis Distributed Hash Table (DHT) yang mengimplementasikan consistent hashing sekaligus menambahkan mekanisme routing cepat agar setiap node dapat menemukan lokasi data secara efisien tanpa server pusat. | Memahami konsep dasar Consistent Hashing dan Chord. |
| 24/11/2026 | Gemini | Berikan contoh implementasi dari konsep umum Consistent Hashing/Chord. | Contoh implementasi sederhana Consistent Hashing dan Chord menggunakan Python. Simulasi menggunakan ruang cincin berukuran m = 4 (ID 0 sampai 15) agar struktur Finger Table dan jejak lompatan (hops) saat lookup mudah diamati. | Memahami alur kode dan menyesuaikannya. |
