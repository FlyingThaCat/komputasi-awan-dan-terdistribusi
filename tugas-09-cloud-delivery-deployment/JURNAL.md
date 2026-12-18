# Jurnal Proses — Tugas 9

## Diskusi deployment model
- Public Cloud memiliki keunggulan dalam skalabilitas dan fleksibilitas, tetapi kurang sesuai untuk menyimpan data kependudukan yang membutuhkan kontrol penuh dari pemerintah.
- Private Cloud memberikan kontrol yang lebih besar terhadap keamanan dan pengelolaan data, tetapi membutuhkan biaya infrastruktur serta pemeliharaan yang lebih besar.
- Hybrid Cloud dipilih karena dapat menggabungkan keunggulan Private Cloud dan Public Cloud sesuai kebutuhan sistem.
- Private Cloud digunakan untuk menyimpan data sensitif seperti NIK, nama, alamat, dan data biometrik. Sementara itu, Public Cloud digunakan untuk layanan pendukung yang tidak mengolah data sensitif.
- Pemilihan Hybrid Cloud mempertimbangkan kebutuhan perlindungan data pribadi serta kemampuan sistem dalam menghadapi lonjakan akses saat pemilu dan pendaftaran sekolah.

## Diskusi service model per komponen
- **IaaS (Infrastructure as a Service)** digunakan untuk database utama, aplikasi penting, dan penyimpanan cadangan karena memberikan kontrol lebih besar terhadap konfigurasi infrastruktur dan keamanan data.
- **PaaS (Platform as a Service)** digunakan untuk pengembangan API integrasi, autentikasi, dan monitoring karena mempermudah proses pengembangan serta pengelolaan aplikasi tanpa harus mengatur seluruh infrastruktur secara manual. Komponen yang mengolah data sensitif tetap berada di lingkungan yang dikendalikan pemerintah.
- **SaaS (Software as a Service)** digunakan untuk portal informasi umum yang tidak menyimpan data sensitif karena dapat digunakan secara langsung tanpa harus membangun aplikasi dari awal.

Pembagian service model tersebut mempertimbangkan kebutuhan keamanan, efisiensi pengelolaan, kemudahan pengembangan, serta tingkat kontrol yang dibutuhkan pada setiap komponen sistem.

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| [Tanggal] | ChatGPT | Apa perbedaan Public Cloud, Private Cloud, Hybrid Cloud, dan Community Cloud? | Setiap deployment model memiliki perbedaan dalam kepemilikan infrastruktur, tingkat kontrol, keamanan, biaya, dan skalabilitas. | Memahami karakteristik setiap model sebagai bahan pertimbangan dalam menentukan deployment model untuk Sistem Data Kependudukan. |
| [Tanggal] | ChatGPT | Apa saja lima karakteristik utama cloud computing menurut NIST? | Lima karakteristik utama cloud computing meliputi on-demand self-service, broad network access, resource pooling, rapid elasticity, dan measured service. | Menghubungkan karakteristik NIST dengan kebutuhan akses berbagai instansi dan lonjakan penggunaan sistem kependudukan. |
| [Tanggal] | ChatGPT | Apa perbedaan IaaS, PaaS, dan SaaS dalam pengelolaan infrastruktur cloud? | IaaS menyediakan infrastruktur komputasi, PaaS menyediakan platform pengembangan aplikasi, sedangkan SaaS menyediakan aplikasi siap pakai. | Menggunakan pemahaman tersebut untuk mempertimbangkan pembagian layanan pada database utama, API integrasi, autentikasi, dan portal informasi umum. |
| [Tanggal] | ChatGPT | Apa saja risiko keamanan dalam penggunaan Hybrid Cloud dan bagaimana cara mengatasinya? | Penggunaan Hybrid Cloud memiliki risiko kebocoran data saat pertukaran informasi, kesalahan konfigurasi, dan gangguan konektivitas. Risiko tersebut dapat dikurangi melalui enkripsi, kontrol akses, audit keamanan, dan koneksi cadangan. | Menyesuaikan pemahaman mengenai risiko dan mitigasi dengan kebutuhan perlindungan data pribadi seperti NIK, alamat, dan data biometrik masyarakat. |
Sesuaikan tanggal, pertanyaan, dan cara pengolahannya dengan penggunaan AI yang benar-benar
