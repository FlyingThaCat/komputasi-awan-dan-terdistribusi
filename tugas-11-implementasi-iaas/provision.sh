#!/bin/bash
# Tugas 11 - Script Otomasi Perusahaan (Skenario: Backup Otomatis Terjadwal)
# Disimulasikan sebagai user-data / cloud-init script yang berjalan otomatis saat VM menyala.

set -euo pipefail

LOG_FILE="/opt/provision/provision.log"
BACKUP_LOG="/opt/provision/backup.log"
SOURCE_DIR="/data/penting"
BACKUP_DIR="/data/backup"
BACKUP_SCRIPT="/opt/provision/run_backup.sh"
CRON_FILE="/etc/cron.d/auto-backup"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

log "Provisioning dimulai - simulasi VM baru menyala"

# 1. Siapkan direktori sumber dan tujuan backup
mkdir -p "$SOURCE_DIR" "$BACKUP_DIR"
touch "$BACKUP_LOG"

# 2. Seed data sampel perusahaan jika direktori sumber masih kosong
if [ -z "$(ls -A "$SOURCE_DIR")" ]; then
    cat <<'EOF' > "$SOURCE_DIR/laporan-operasional.csv"
tanggal,transaksi,total_pendapatan
2026-12-15,142,18500000
2026-12-16,158,21300000
EOF
    cat <<'EOF' > "$SOURCE_DIR/konfigurasi-internal.conf"
APP_ENV=production
BACKUP_RETENTION_DAYS=7
REGION=ap-southeast-1
EOF
    echo "DB_SNAPSHOT_OK $(date '+%Y-%m-%d %H:%M:%S')" > "$SOURCE_DIR/db-snapshot.txt"
    log "Data sampel perusahaan dibuat di $SOURCE_DIR"
fi

# 3. Buat script eksekusi backup yang akan dipanggil saat startup dan oleh cron
cat <<'EOF' > "$BACKUP_SCRIPT"
#!/bin/bash
set -euo pipefail

SOURCE_DIR="/data/penting"
BACKUP_DIR="/data/backup"
BACKUP_LOG="/opt/provision/backup.log"
TIMESTAMP="$(date '+%Y%m%d-%H%M%S')"
TARGET_DIR="$BACKUP_DIR/backup-$TIMESTAMP"

mkdir -p "$TARGET_DIR"
rsync -a "$SOURCE_DIR/" "$TARGET_DIR/"

FILE_COUNT=$(find "$TARGET_DIR" -type f | wc -l | tr -d ' ')
echo "$(date '+%Y-%m-%d %H:%M:%S') - [BACKUP OK] $FILE_COUNT file disalin ke $TARGET_DIR" >> "$BACKUP_LOG"
EOF
chmod +x "$BACKUP_SCRIPT"
log "Script backup dibuat di $BACKUP_SCRIPT"

# 4. Jalankan backup awal saat VM pertama kali menyala
"$BACKUP_SCRIPT"
log "Backup awal selesai dijalankan"

# 5. Daftarkan cron job terjadwal (setiap 1 menit untuk simulasi; di produksi mis. '0 2 * * *')
cat <<EOF > "$CRON_FILE"
SHELL=/bin/bash
PATH=/usr/local/sbin:/usr/local/bin:/sbin:/bin:/usr/sbin:/usr/bin
* * * * * root $BACKUP_SCRIPT
EOF
chmod 0644 "$CRON_FILE"
log "Cron job terdaftar di $CRON_FILE (jadwal: setiap 1 menit)"

# 6. Nyalakan daemon cron
service cron start
log "Service cron aktif"

log "Provisioning selesai - VM siap dan otomasi backup berjalan"

# Jaga container tetap hidup & tampilkan log provisioning + backup ke stdout
tail -f "$LOG_FILE" "$BACKUP_LOG"
