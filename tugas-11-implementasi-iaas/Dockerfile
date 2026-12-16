# Simulasi "VM Linux kustom" - pakai base image OS penuh, BUKAN slim/alpine,
# supaya mendekati pengalaman provisioning VM (banyak tool tersedia).
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install tools yang dibutuhkan untuk skenario backup otomatis (cron, rsync, curl)
RUN apt-get update && \
    apt-get install -y --no-install-recommends cron rsync curl && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /opt/provision

COPY provision.sh .
RUN chmod +x provision.sh

# TODO 2: tentukan entrypoint yang menjalankan provision.sh saat container start
# (simulasi user-data script yang jalan otomatis saat VM cloud pertama kali menyala).
ENTRYPOINT ["./provision.sh"]
