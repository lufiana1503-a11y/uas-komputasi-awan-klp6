# Logbook Proyek - UAS Komputasi Awan Kelompok 6

## 17 Desember 2026 - Anggota 2 (Ruslan)
- Memperbaiki `package.json` (`main` dan `scripts.start` diarahkan ke `index.js` karena sebelumnya menunjuk ke `app.js`).
- Menambahkan `.env.example`, `.dockerignore`, `Dockerfile` (multi-stage build, user non-root `appuser`, dan `HEALTHCHECK` ke `/health`), serta `docker-compose.yml` untuk layanan `portal` (port `5001`), `nextcloud` (port host `8085`), dan `db` (MariaDB) dengan volume persisten dan healthcheck.
- Menjalankan stack Docker (`notaris-portal`, `notaris-nextcloud`, `notaris-nc-db`) hingga status `healthy`, membuka port `5001` dan `8085` pada interface `tailscale0` di UFW, serta menyimpan bukti deployment.

## 17 Desember 2026 - Anggota 1
- Menyelesaikan instalasi awal Nextcloud (`30.0.17.2`) dan mengatur `trusted_domains` (`localhost`, `127.0.0.1`, `100.115.49.71`, `192.168.1.104`).
- Melakukan pengujian akses via `curl` untuk host terdaftar (`100.115.49.71:8085`) dan host tidak terdaftar (`evil.example.com`), lalu menyimpan hasilnya ke `bukti/anggota1-trusted-domains.txt` (commit `f36a925`).
- Menambahkan diagram arsitektur sistem berbasis Mermaid di `docs/arsitektur.md` (commit `dd0ed33`).
