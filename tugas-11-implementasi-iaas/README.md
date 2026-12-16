# Tugas 11 (Pekan 11) — Implementasi IaaS

**Materi terkait:** Infrastructure as a Service (IaaS).

## Studi Kasus

Sebuah perusahaan butuh **server Linux kustom** untuk menjalankan script otomasi internal (mis. backup rutin, pembersihan log, health check) dengan **biaya minimal**.

## Kenapa Docker, Bukan AWS/Azure Free Tier?

Materi IaaS biasanya diajarkan dengan provisioning VM sungguhan di AWS EC2/Azure Free Tier. Di kelas ini, kita **sengaja mengganti dengan Docker container** sebagai simulasi VM, supaya:
- Tidak ada risiko tidak sengaja kena biaya (VM cloud tetap bisa menagih walau "free tier" jika lupa dimatikan, kena data transfer, dsb).
- Tidak perlu kartu kredit/verifikasi identitas untuk daftar akun cloud.
- Semua bisa dikerjakan offline di laptop, kapan saja, tanpa kuota internet besar.

**Konsekuensi yang harus kalian sadari dan analisis** (bagian penting dari penilaian tugas ini): container Docker **bukan virtualisasi penuh** seperti VM sungguhan — container berbagi kernel dengan host, sedangkan VM (baik on-premise via VirtualBox maupun di cloud) punya kernel sendiri yang terisolasi penuh lewat hypervisor. Ini akan kalian bahas di bagian analisis.

## Tugas Kelompok

1. Buat `Dockerfile` yang mensimulasikan "VM Linux kustom" — mulai dari base image OS penuh (bukan `-slim`/`-alpine`), lalu install tools yang dibutuhkan skrip otomasi kalian (mis. `cron`, `rsync`, `curl`).
2. Tulis `provision.sh` — script Bash otomasi **perusahaan** yang benar-benar berguna, pilih salah satu skenario (atau buat versi kalian sendiri, jelaskan di README):
   - **Backup otomatis**: mem-backup sebuah folder ke folder lain terjadwal (pakai `cron`).
   - **Log rotation & cleanup**: menghapus/mengompres log lebih dari N hari.
   - **Health check**: mengecek periodik apakah sebuah service (mis. port tertentu) masih hidup, dan mencatat ke file log jika mati.
3. `Dockerfile` harus meng-copy `provision.sh` ke dalam image dan menjalankannya sebagai bagian dari startup container (simulasi: begitu "VM" menyala, otomasi langsung aktif — seperti *user data script* di EC2).
4. Buktikan otomasi benar-benar berjalan di dalam container (mis. tunjukkan file backup baru muncul, atau log rotation terjadi, atau health check mendeteksi service mati) — screenshot/log di `bukti/`.

## Cara Menjalankan

```bash
docker build -t foodgo-custom-vm .
docker run --rm -it foodgo-custom-vm
```

## Analisis yang Wajib Ditulis di `README.md`

1. **Jelaskan mengapa skenario ini termasuk IaaS (bukan PaaS/SaaS) — kaitkan dengan siapa yang bertanggung jawab mengelola apa (OS, runtime, aplikasi) di model IaaS.**

   Skenario ini masuk ke IaaS karena yang kita pakai di sini sebatas infrastruktur komputasinya (CPU, RAM, storage, dan jaringan virtual yang diibaratkan dari Docker engine/host). Urusan sistem operasi (`ubuntu:22.04`), install paket (`cron`, `rsync`, `curl`), konfigurasi jadwal di `/etc/cron.d/`, sampai bikin script Bash (`provision.sh`) dan ngatur folder data semuanya dipegang oleh kita sendiri sebagai pengguna.

   Kalau pakai PaaS, kita tinggal push kode aplikasi tanpa perlu pusingin OS, install `apt-get`, atau nyalain daemon `cron` segala. Apalagi kalau SaaS, kita tinggal pakai layanan backup yang sudah jadi lewat web atau aplikasi tanpa akses ke server Linux-nya sama sekali. Di sini karena kita yang pegang kontrol penuh mulai dari OS ke atas, jelas ini model IaaS.

2. **Jelaskan perbedaan Docker container vs VM sungguhan (isolasi kernel, overhead, use case mana yang lebih cocok untuk container vs VM) — dan kapan simulasi Docker ini tidak cukup merepresentasikan IaaS asli (mis. jika perusahaan butuh kernel Linux custom atau OS berbeda dari host).**

   Perbedaan utamanya ada di cara virtualisasinya. VM sungguhan jalan di atas hypervisor dan punya kernel OS sendiri yang terpisah total dari mesin fisik, sedangkan container Docker berbagi kernel yang sama dengan host-nya (cuma diisolasi prosesnya pakai namespaces dan cgroups). Dampaknya, Docker jauh lebih ringan dan nyala dalam hitungan detik, sedangkan VM lebih berat karena harus booting satu OS penuh beserta kernelnya dan makan RAM/disk lebih besar.

   Karena itu, container lebih cocok buat aplikasi stateless, microservices, atau lingkungan dev/testing yang butuh cepat dan konsisten. Sementara VM lebih cocok buat server yang butuh isolasi keamanan ketat (misalnya multi-tenant), butuh kontrol penuh sampai level OS/kernel, atau menjalankan aplikasi lama (monolith) yang memang didesain untuk satu server penuh.

   Simulasi Docker ini **tidak cukup** merepresentasikan IaaS asli kalau:
   - Perusahaan butuh kernel Linux versi tertentu, custom kernel module, atau ubah parameter `sysctl` tingkat kernel yang dibatasi oleh container.
   - OS yang dibutuhkan beda dari host (misalnya butuh VM Windows Server di atas host Linux).
   - Aplikasi butuh `systemd` sebagai init system penuh (di container tadi kita harus akali dengan `service cron start` manual).
   - Butuh manajemen disk/jaringan level infrastruktur seperti attach volume EBS, partisi disk, atau aturan firewall VPC/Security Group.

3. **Estimasi kasar: jika ini benar-benar di-deploy ke VM cloud (mis. AWS EC2 t2.micro Free Tier), instance seperti apa yang dibutuhkan dan berapa biayanya jika keluar dari batas free tier?**

   Karena script-nya cuma menjalankan `cron` dan `rsync` untuk file-file kecil/konfigurasi, bebannya sangat ringan. Instance **`t2.micro`** atau **`t3.micro`** (1-2 vCPU, RAM 1 GiB) dengan disk **EBS gp3 sekitar 10-20 GiB** sudah lebih dari cukup.

   Di AWS Free Tier (12 bulan pertama untuk akun baru), ada jatah 750 jam/bulan untuk `t2.micro`/`t3.micro` dan 30 GiB EBS, jadi kalau cuma 1 VM nyala 24 jam penuh (sekitar 730 jam/bulan) masih gratis.

   Kalau sudah lewat masa Free Tier, perkiraan biaya on-demand per bulannya (misal di region Singapore `ap-southeast-1`):
   - Sewa instance `t3.micro` / `t2.micro`: sekitar $0.013 - $0.0146 per jam, kalau nyala 730 jam jatuhnya sekitar **$9.5 - $10.6 per bulan**.
   - Storage EBS gp3 20 GiB: sekitar $0.096 per GB, jadi sekitar **$1.9 per bulan**.
   - Total kasarnya sekitar **$11.5 - $12.5 per bulan** (kurang lebih Rp180 ribuan/bulan). Biaya ini masih bisa ditekan lagi kalau VM-nya tidak dinyalakan 24 jam penuh, misalnya cuma dinyalakan pas jam backup saja.

## Struktur Submission

```
tugas-11-implementasi-iaas/
├── README.md      # Analisis IaaS + perbedaan Docker vs VM
├── JURNAL.md
├── Dockerfile
├── provision.sh
└── bukti/          # Bukti otomasi berjalan (log, screenshot)
```

## Rubrik Penilaian (Tugas 11)

| Komponen | Bobot | Kriteria |
|---|---|---|
| `Dockerfile` valid & ter-build | 20% | Image berhasil dibangun dari base OS penuh |
| Script otomasi benar-benar berfungsi | 35% | Bukti nyata (log/screenshot) otomasi berjalan sesuai skenario dipilih |
| Analisis IaaS & keterbatasan simulasi Docker | 30% | Paham perbedaan container vs VM, bukan sekadar definisi |
| Proses & kontribusi kelompok | 15% | `JURNAL.md`, commit history |

## Batasan Penggunaan AI (Level 2)

Kebijakan **Level 2 (AI Assisted Idea Generation & Structuring)** berlaku — lihat [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Boleh bertanya opsi skenario otomasi apa saja yang umum dipakai; **tidak boleh** meminta AI menuliskan isi `provision.sh` atau `Dockerfile` secara lengkap. Catat pemakaian AI di "Log Penggunaan AI" pada `JURNAL.md`.

- `JURNAL.md` wajib menjelaskan fungsi tiap bagian `provision.sh` yang kalian tulis, termasuk apa yang terjadi jika salah satu baris dihapus (coba sendiri dan catat hasilnya).
