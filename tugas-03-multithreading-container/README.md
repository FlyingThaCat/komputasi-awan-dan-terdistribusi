# Tugas 3 (Pekan 3) — Efisiensi Proses & Kontainer

**Materi terkait:** Threading, Virtualization, Containers.

## Studi Kasus

Server FoodGo boros sumber daya karena setiap permintaan pesanan masuk diproses sebagai **proses baru yang berat** (mis. `fork()` proses OS penuh per request). Saat 100 pesanan masuk bersamaan, server kehabisan memori karena tiap proses membawa overhead-nya sendiri.

## Tugas Kelompok

1. Implementasikan **simulasi pesanan masuk** di Python (`src/order_simulator.py`) yang memproses banyak pesanan **secara konkuren memakai multithreading** (bukan multiprocessing, bukan sekuensial biasa).
2. Program harus mensimulasikan **race condition yang sengaja dibuat lalu diperbaiki** — buktikan pemahaman kalian tentang `Lock`/sinkronisasi dengan cara:
   - Jalankan dulu versi TANPA lock, tunjukkan hasil counter yang salah (screenshot/log).
   - Perbaiki dengan `threading.Lock()`, tunjukkan hasil counter yang benar.
   - Tulis perbandingan ini di `JURNAL.md`.
3. Paketkan program ke dalam **Docker container** (`Dockerfile` disediakan skeleton-nya, lengkapi bagian yang kosong).
4. Jalankan container di laptop, buktikan program tetap berjalan benar di dalam container (screenshot/video di `bukti/`).

## Skeleton yang Disediakan

- `src/order_simulator.py` — kerangka program dengan `# TODO` di bagian logika inti (worker function, penggunaan lock, agregasi hasil). **Kalian wajib mengisi bagian TODO sendiri** — ini bagian penilaian utama.
- `requirements.txt` — kosong/minimal (program ini sengaja hanya pakai standard library Python, tidak perlu dependency eksternal).
- `Dockerfile` — kerangka dengan beberapa baris `# TODO`, lengkapi agar image bisa di-build dan dijalankan.

## Jawaban Tugas Kelompok

### 1. Implementasi Simulasi Pesanan Menggunakan Multithreading

Simulasi pemrosesan pesanan FoodGo menggunakan bahasa pemrograman Python dengan modul `threading`. Program memproses 100 pesanan menggunakan 10 thread pekerja secara konkuren.

Setiap thread bertanggung jawab memproses 10 pesanan melalui fungsi `worker()` dan `process_order()`. Setelah seluruh thread selesai dijalankan, program menampilkan jumlah pesanan yang berhasil dicatat melalui variabel `processed_count`.

Penggunaan multithreading bertujuan untuk mengurangi penggunaan sumber daya karena setiap thread berbagi ruang memori dalam satu proses.

**Source Code:** [order_simulator.py](src/order_simulator.py)

### 2. Simulasi Race Condition dan Perbaikan Menggunakan Lock

#### A. Percobaan Tanpa Lock

Pada percobaan tanpa Lock, beberapa thread mengakses dan memperbarui variabel `processed_count` secara bersamaan. Kondisi ini menyebabkan terjadinya race condition karena beberapa thread membaca nilai yang sama dan saling menimpa hasil pembaruan.

| Percobaan | Jumlah Pesanan | Hasil processed_count |
|---|---|---|
| 1 | 100 | 40 |
| 2 | 100 | 39 |
| 3 | 100 | 37 |

**Bukti pengujian tanpa Lock:**

![Tanpa Lock](bukti/dockerBuild_tanpaLock.png)

#### B. Percobaan Dengan Lock

Penggunaan `threading.Lock()` bertujuan untuk memastikan hanya satu thread yang dapat membaca dan memperbarui variabel `processed_count` dalam satu waktu pada bagian critical section.

Berdasarkan bukti pengujian dengan Lock, jumlah pesanan yang tercatat sesuai dengan jumlah pesanan yang diharapkan, yaitu 100 pesanan.

**Bukti pengujian dengan Lock:**

![Dengan Lock](bukti/dockerBuild_denganLock.png)

#### C. Perbandingan Hasil Pengujian

| Aspek | Tanpa Lock | Dengan Lock |
|---|---|---|
| Sinkronisasi | Tidak ada | Menggunakan threading.Lock() |
| Race Condition | Terjadi | Dapat dicegah |
| Hasil Penghitungan | 40, 39, dan 37 | 100 |
| Konsistensi Data | Tidak konsisten | Sesuai hasil yang diharapkan |

Dokumentasi percobaan dapat dilihat pada [JURNAL.md](JURNAL.md).

### 3. Implementasi Docker Container

Program simulasi pesanan dikemas menggunakan Docker agar dapat dijalankan pada lingkungan yang konsisten dan mengurangi permasalahan akibat perbedaan konfigurasi perangkat.

Konfigurasi Dockerfile yang digunakan meliputi:

- Menggunakan base image `python:3-slim`.
- Menentukan direktori kerja `/app`.
- Menyalin file `requirements.txt`.
- Menginstal dependensi yang diperlukan.
- Menyalin folder `src` ke dalam container.
- Menjalankan program `order_simulator.py` secara otomatis ketika container dijalankan.

**File konfigurasi:** [Dockerfile](Dockerfile)

### 4. Pengujian Program dalam Docker Container

Proses pembuatan Docker image dilakukan menggunakan perintah berikut:

    docker build -t order-simulator .

Setelah Docker image berhasil dibuat, container dijalankan menggunakan perintah:

    docker run --rm order-simulator

Berdasarkan bukti pengujian versi dengan Lock, program menghasilkan output berikut:

    Total pesanan diproses: 100 (seharusnya 100)

Hasil tersebut menunjukkan bahwa program versi dengan Lock dapat dijalankan dalam Docker container dan menghasilkan jumlah pesanan sesuai dengan yang diharapkan.

**Bukti eksekusi Docker Container:**

![Hasil Docker Container](bukti/dockerBuild_denganLock.png)

## Cara Menjalankan (Setelah Skeleton Dilengkapi)

Tanpa Docker (langsung di laptop, untuk debugging cepat):
```bash
cd tugas-03-multithreading-container
python3 src/order_simulator.py
```

Dengan Docker (wajib untuk submission akhir):
```bash
cd tugas-03-multithreading-container
docker build -t foodgo-order-sim .
docker run --rm foodgo-order-sim
```

## Struktur Submission

```
tugas-03-multithreading-container/
├── README.md          # Analisis: race condition, perbaikan, kenapa threading (bukan multiprocessing/proses OS)
├── JURNAL.md           # Log sebelum/sesudah lock, error yang ditemui saat build Docker
├── Dockerfile
├── requirements.txt
├── src/
│   └── order_simulator.py
└── bukti/              # Screenshot/video: hasil counter salah (tanpa lock), hasil benar (dengan lock), container jalan
```

## Rubrik Penilaian (Tugas 3)

| Komponen | Bobot | Kriteria |
|---|---|---|
| Implementasi multithreading benar | 30% | Worker benar-benar konkuren (bukan `time.sleep` yang menyamarkan sekuensial), pakai `threading` |
| Bukti race condition & perbaikan lock | 25% | Ada bukti nyata (log/screenshot) sebelum & sesudah, bukan cuma klaim di teks |
| Dockerfile & eksekusi container | 20% | Image ter-build, container jalan dan hasilkan output yang sama seperti tanpa Docker |
| Analisis (kenapa threading, bukan proses berat) | 15% | Mengaitkan balik ke masalah "server boros resource" di studi kasus |
| Proses & kontribusi kelompok | 10% | `JURNAL.md`, commit history |

## Batasan Penggunaan AI (Level 2)

Kebijakan **Level 2 (AI Assisted Idea Generation & Structuring)** berlaku — lihat [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Boleh bertanya ke AI soal opsi umum menangani race condition (mis. "apa saja cara sinkronisasi thread di Python"); **tidak boleh** meminta AI menuliskan isi bagian `# TODO` di `order_simulator.py`/`Dockerfile`. Catat pemakaian AI di "Log Penggunaan AI" pada `JURNAL.md`.

- Bagian `# TODO` di `order_simulator.py` dan `Dockerfile` sengaja dikosongkan — solusi yang identik persis antar kelompok (termasuk nama variabel, komentar) akan diperiksa lebih lanjut.
- `JURNAL.md` wajib menunjukkan bukti nyata percobaan **sebelum** (race condition muncul) dan **sesudah** (`Lock()` dipasang) — bukan cuma klaim tanpa data pembanding.
