# Jurnal Proses — Tugas 10

## Setup Nginx & multi-instance

- Kendala saat konfigurasi upstream: port 8080  nginx  dipake aplikasi lain sehingga containernya error saat dirun, cara mengatasinya dengan mengganti port 8080 menjadi port 8081

## Hasil Load Test Horizontal (3 instance)

- Distribusi request per instance:

	![alt text](<bukti/test-hasil-masing-masing-instance-app1app2app3menangani%20request.png>)

## Hasil Setelah Scale-up (4 instance)

- Distribusi request per instance:

	![alt text](<bukti/hasil%20Simulasikan%20scale-up%20manual.png>)

## Hasil Vertical Scaling (1 instance besar)

- Latensi/kegagalan dibanding horizontal:

	![alt text](<bukti/hasil%20Simulasikan%20Vertical%20Scaling.png>)

tidak ada kegagalan yang tercatat

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal    | Tool AI | Prompt yang diberikan                              | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
| ---------- | ------- | -------------------------------------------------- | ---------------------- | ------------------------------------------ |
| 17/12/2026 | Gemini  | cara kerja horizontal scaling dan vertical scaling | Untuk memahami cara kerja keduanya, bayangkan Anda punya sebuah restoran yang sedang ramai pengunjung.<br><br>Vertical Scaling (Scale-Up): Anda mengganti koki yang ada dengan koki yang jauh lebih cepat, tangkas, dan punya dapur serta alat masak yang lebih besar.<br><br>Horizontal Scaling (Scale-Out): Anda tetap memakai koki dengan kemampuan standar, tetapi Anda merekrut beberapa koki baru untuk memasak secara bersamaan.                       | Menulis ulang sesuai pemahaman, lalu membandingkan cara kerja keduanya                                         |
