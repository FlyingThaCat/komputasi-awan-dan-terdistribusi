"""FoodGo — contoh perbaikan untuk audit Twelve-Factor App."""

import os
import sys
from dotenv import load_dotenv

load_dotenv()

import requests


def baca_env(nama):
    """Tolak konfigurasi kosong tanpa menampilkan nilai rahasia."""
    nilai = os.getenv(nama, "").strip()
    if not nilai:
        raise ValueError(f"Environment variable {nama} belum diisi.")
    return nilai


def kirim_notifikasi_pembayaran(user_id, jumlah):
    """Kirim notifikasi hanya jika fungsi ini dipanggil secara eksplisit."""
    url = baca_env("PAYMENT_API_URL")
    api_key = baca_env("PAYMENT_API_KEY")
    response = requests.post(
        url,
        headers={"Authorization": f"Bearer {api_key}"},
        json={"user_id": user_id, "jumlah": jumlah},
    )
    return response.status_code


def catat_log(pesan):
    print(pesan, flush=True)


def main():
    for nama in ("DATABASE_URL", "PAYMENT_API_KEY", "PAYMENT_API_URL"):
        baca_env(nama)
    catat_log("Aplikasi dimulai")


if __name__ == "__main__":
    try:
        main()
    except ValueError as error:
        sys.exit(str(error))
