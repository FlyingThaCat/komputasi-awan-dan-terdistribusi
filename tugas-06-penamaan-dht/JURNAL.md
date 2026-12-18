# Jurnal Proses — Tugas 6

## Implementasi find_successor

### Kesalahan pertama yang ditemui

Pada proses implementasi fungsi `find_successor`, ditemukan kesalahan dalam penulisan sintaks *wrap-around*, yaitu `sorted(self.nodes.keys[0]())`. Kesalahan tersebut menyebabkan program mengalami error ketika nilai hash key lebih besar daripada seluruh nilai hash node yang terdapat dalam ring.

Selain itu, diperlukan penanganan kondisi ketika ring masih kosong agar program tidak mengalami error saat melakukan pencarian node.

### Cara memperbaikinya

- Menambahkan pengecekan kondisi ketika ring kosong dengan mengembalikan nilai `None`.
- Mengurutkan ID node menggunakan `sorted(self.nodes.keys())`.
- Mencari node dengan nilai hash terkecil yang lebih besar atau sama dengan nilai hash key.
- Mengganti sintaks wrap-around yang salah menjadi `return min(self.nodes)` agar pencarian kembali ke node dengan nilai hash terkecil ketika tidak ditemukan node yang memenuhi kondisi.

Dengan perbaikan tersebut, proses pencarian successor dapat berjalan sesuai dengan konsep ring topology pada Chord DHT.

## Skenario join/leave

### Hasil sebelum dan sesudah node baru bergabung

Pada kondisi awal, terdapat empat node yang tergabung dalam ring, yaitu:

| Nama Node | ID Hash | Alamat IP |
|---|---|---|
| node-bandung-1 | 40 | 10.0.0.3 |
| node-jakarta-2 | 102 | 10.0.0.2 |
| node-surabaya-1 | 136 | 10.0.0.4 |
| node-jakarta-1 | 177 | 10.0.0.1 |

Urutan ring sebelum node baru bergabung:

`40 → 102 → 136 → 177 → 40`

Setelah node-medan-1 dengan ID hash 123 bergabung, urutan ring berubah menjadi:

`40 → 102 → 123 → 136 → 177 → 40`

Node Medan menempati posisi di antara node Jakarta-2 dan Surabaya-1. Node tersebut mengambil tanggung jawab terhadap key dengan nilai hash 103 sampai 123 yang sebelumnya menjadi tanggung jawab node Surabaya-1.

Pada pengujian ini, ketiga kurir yang telah didaftarkan tidak mengalami perubahan node penanggung jawab karena nilai hash masing-masing berada di luar rentang tersebut.

**Bukti sebelum dan sesudah node bergabung:**

![Sebelum dan sesudah node bergabung](bukti/output%20sebelum%20dan%20sesudah%20node%20baru%20bergabung.png)

### Hasil sebelum dan sesudah node keluar

Pada skenario berikutnya, node-jakarta-1 dengan ID hash 177 dikeluarkan dari ring.

Urutan ring sebelum node keluar:

`40 → 102 → 123 → 136 → 177 → 40`

Urutan ring setelah node keluar:

`40 → 102 → 123 → 136 → 40`

Setelah node Jakarta-1 keluar, tanggung jawab terhadap key dengan nilai hash 137 sampai 177 dialihkan kepada node Bandung-1 dengan ID hash 40 melalui mekanisme wrap-around.

Hasil proses lookup menunjukkan bahwa alamat IP kurir yang diuji masih dapat ditemukan meskipun terjadi perubahan jumlah node dalam ring.

**Bukti sebelum dan sesudah node keluar:**

![Hasil setelah node keluar](bukti/hasil%20setelah%20node%20keluar.png)

### Hasil Perbandingan Pengujian

| ID Kurir | Hash Key | Sebelum Join | Setelah Join | Setelah Leave |
|---|---|---|---|---|
| kurir-001 | 50 | Node 102 | Node 102 | Node 102 |
| kurir-002 | 28 | Node 40 | Node 40 | Node 40 |
| kurir-003 | 132 | Node 136 | Node 136 | Node 136 |

Berdasarkan hasil simulasi, penambahan dan pengurangan node tidak selalu menyebabkan seluruh key berpindah penanggung jawab. Hanya key yang berada dalam rentang perubahan tanggung jawab node yang mengalami perpindahan.

Hal tersebut menunjukkan karakteristik Consistent Hashing yang dapat meminimalkan perubahan distribusi data ketika terjadi perubahan topologi jaringan.


| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| 24/11/2026 | Gemini | Bagaimana konsep umum Consistent Hashing/Chord? | Consistent Hashing adalah teknik distribusi data dalam sistem terdistribusi yang memetakan node (server) dan key (data) ke dalam ruang alamat berbentuk lingkaran (hash ring) agar perubahan jumlah server tidak memicu perpindahan data besar-besaran. Chord adalah protokol Peer-to-Peer (P2P) berbasis Distributed Hash Table (DHT) yang mengimplementasikan consistent hashing sekaligus menambahkan mekanisme routing cepat agar setiap node dapat menemukan lokasi data secara efisien tanpa server pusat. | Memahami konsep dasar Consistent Hashing dan Chord. |
| 24/11/2026 | Gemini | Berikan contoh implementasi dari konsep umum Consistent Hashing/Chord. | Contoh implementasi sederhana Consistent Hashing dan Chord menggunakan Python. Simulasi menggunakan ruang cincin berukuran m = 4 (ID 0 sampai 15) agar struktur Finger Table dan jejak lompatan (hops) saat lookup mudah diamati. | Memahami alur kode dan menyesuaikannya. |
