## 17 Desember 2026 - Anggota 2 (Ruslan)
- Memperbaiki `package.json` (`main` dan `scripts.start` diarahkan ke `index.js` karena sebelumnya menunjuk ke `app.js`).
- Menambahkan `.env.example`, `.dockerignore`, `Dockerfile` (multi-stage build, user non-root `appuser`, dan `HEALTHCHECK` ke `/health`), serta `docker-compose.yml` untuk layanan `portal` (port `5001`), `nextcloud` (port host `8085`), dan `db` (MariaDB) dengan volume persisten dan healthcheck.
- Menjalankan stack dengan `docker compose up -d --build` dan memverifikasi ketiga container berstatus `healthy` serta endpoint `/health` portal merespons normal.
