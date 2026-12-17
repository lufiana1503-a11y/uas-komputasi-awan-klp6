# Kantor Notaris Andi Rahmah, S.H., M.Kn.

Portal kantor notaris yang menautkan staf ke folder berkas di **Nextcloud**.

## Login
Akun awal: **admin / admin123** (bisa membuka Panel Admin) dan **user / user123**.
Data pengguna dan log aktivitas disimpan di `DATA_DIR/db.json`. Panel Admin menampilkan aktivitas secara langsung (real-time).

## Kebutuhan
- Node.js 20 atau lebih baru
- Nextcloud dengan folder **Akta-Klien** dan **Template**
- Docker & Docker Compose (untuk menjalankan stack container)

## Konfigurasi
Semua pengaturan ada di file `.env` (mengacu pada `.env.example`). Untuk Nextcloud, `trusted_domains` dikonfigurasi agar mendukung akses lokal maupun Tailscale/LAN.

## Menjalankan dengan Docker Compose
```bash
docker compose up -d --build
docker compose ps
