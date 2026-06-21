# 9router Docker Setup

## Cara deploy

# 1. Copy source 9router ke build context
bash setup.sh

# 2. Build image
docker compose build

# 3. Stop 9router systemd dulu (biar gak bentrok port)
sudo systemctl stop 9router

# 4. Jalankan via Docker
docker compose up -d

# 5. Cek log
docker compose logs -f

# 6. Kalau mau balik ke systemd:
# docker compose down
# sudo systemctl start 9router

## Catatan
- Port 20128 di-map ke host
- Data SQLite disimpan di Docker volume (persisten)
- RAM usage: ~200-400MB untuk container
- Kalau WhatsApp bridge disconnect, coba uncomment network_mode: host
