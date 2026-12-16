# Jurnal Proses — Tugas 11

## Pemilihan skenario otomasi
- Skenario yang dipilih adalah **backup otomatis terjadwal** pakai `cron` dan `rsync`. Alasannya cukup simpel dan kepakai di operasional server sehari-hari: data penting perusahaan di-backup otomatis pas VM baru nyala, lalu dilanjutkan rutin lewat `cron` tanpa perlu dijalankan manual.

## Penjelasan tiap bagian `provision.sh` & uji hapus baris
- `set -euo pipefail`: biar script langsung berhenti kalau ada command yang error atau variabel yang kosong, jadi tidak lanjut diam-diam kalau ada yang gagal. Kalau baris ini dihapus dan misalnya direktori gagal dibuat, script bakal tetap jalan terus sampai bawah.
- `mkdir -p "$SOURCE_DIR" "$BACKUP_DIR"`: memastikan folder `/data/penting` dan `/data/backup` ada sebelum dipakai. Kalau dihapus, `rsync` akan error karena folder tujuannya belum ada.
- Blok pembuatan data sampel (`laporan-operasional.csv`, `konfigurasi-internal.conf`, `db-snapshot.txt`): isi contoh file kalau `/data/penting` masih kosong. Kalau dihapus, backup tetap jalan tapi foldernya kosong (0 file yang ke-copy).
- Pembuatan `/opt/provision/run_backup.sh` dan pemanggilan awalnya: ini script inti yang menjalankan `rsync -a` ke folder ber-timestamp. Kalau pemanggilan awalnya dihapus, container tidak langsung punya backup saat baru nyala dan harus nunggu jadwal `cron` berikutnya.
- Pembuatan `/etc/cron.d/auto-backup` + `service cron start`: mendaftarkan jadwal tiap 1 menit (`* * * * *`) untuk keperluan simulasi dan menyalakan daemon `cron`. Kalau `service cron start` dihapus, file jadwalnya ada tapi backup otomatisnya tidak akan pernah jalan karena di container Ubuntu tidak ada `systemd` yang menyalakan `cron` otomatis.
- `tail -f "$LOG_FILE" "$BACKUP_LOG"`: menahan container supaya tidak langsung exit setelah `provision.sh` selesai, sekaligus nampilin log ke `docker logs`. Kalau baris ini dihapus, container langsung mati (`Exited (0)`) begitu provisioning beres dan `cron` ikut berhenti.

## Kendala saat build/run
- Awalnya sempat mengira `cron` bakal langsung aktif setelah file `/etc/cron.d/auto-backup` dibuat seperti di VM Ubuntu biasa. Ternyata di Docker tidak pakai `systemd`, jadi `service cron start` harus dipanggil manual di `provision.sh`, dan file cron-nya perlu permission `0644` serta deklarasi `PATH` supaya `rsync` kebaca.

## Bukti otomasi berjalan
- Hasil pengecekan container disimpan di [`bukti/verifikasi-backup-cron.log`](bukti/verifikasi-backup-cron.log).
- Terlihat saat container nyala di `10:41:00`, backup awal langsung jalan dan bikin folder `backup-20261216-104100` (isi 3 file). Satu menit kemudian (`10:42:01`), `cron` jalan otomatis dan bikin folder baru `backup-20261216-104201` dengan 3 file yang sama.

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| 2026-12-16 | Gemini | cara jalanin cron di container Ubuntu tanpa systemd | Saran pakai skenario backup `cron` + `rsync`, nyalain `service cron start` manual + `tail -f`, serta poin perbandingan container vs VM | Dicoba build dan run langsung di Docker lokal, lalu penjelasannya ditulis ulang dengan bahasa sendiri. |
