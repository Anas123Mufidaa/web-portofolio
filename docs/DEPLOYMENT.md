# Auto-deploy Vercel

Gunakan integrasi Git di proyek Vercel `web-portofolio-faris`. Repo GitHub yang terhubung adalah `Anas123Mufidaa/web-portofolio`. Tidak perlu membuat proyek baru atau menambahkan token Vercel ke GitHub untuk jalur ini.

## Pengaturan sekali saja

1. Di Vercel, periksa **Settings → Git** dan koneksi ke repo. Pastikan **Production** melacak branch `main`.
2. Pilih preset **Other**, root direktori repo, dan Node.js 24.x. Biarkan perintah instalasi, build, dan direktori output mengikuti [vercel.json](../vercel.json).
3. Aktifkan variabel sistem Vercel. Untuk menetapkan domain utama secara eksplisit, isi `SITE_URL` dengan origin HTTPS tanpa path. Jika kosong, skrip memakai `VERCEL_PROJECT_PRODUCTION_URL`, kemudian `VERCEL_URL`. Nilai ini dipakai untuk canonical, Open Graph, robots dan sitemap.
4. Setelah siap menerbitkan, push perubahan ke branch fitur untuk menguji Preview, lalu merge ke `main` untuk memicu Production. Redeploy commit lama akan mengulang konfigurasi yang lama.

## Cara kerja

Vercel menjalankan `npm ci --include=dev`, lalu `sh tool/vercel_build.sh`. Skrip mengunduh Dart 3.13.0 dari arsip resmi, memeriksa SHA-256, memasang dependensi sesuai lockfile dan mengaktifkan Jaspr CLI 0.23.5. Perintah `npm run build` mengompilasi CSS, membangun Jaspr dan memeriksa 9 halaman di `build/jaspr/`.

Jika muncul `dart: command not found`, periksa commit dan root repo pada deployment. Log harus memuat `Installing Dart 3.13.0` sebelum build Tailwind. Periksa halaman utama, `/film/nada-senja`, `/band/arunika`, `/event/nada-senja` dan `/sitemap.xml` pada URL Preview.

## GitHub Actions

Workflow Portfolio menjalankan pemeriksaan terpisah. Vercel Git tidak otomatis menunggu hasil tes GitHub. Jika hasil tes wajib lulus sebelum produksi, terapkan aturan branch yang mewajibkan pull request dan status `verify` sebelum merge ke `main`.

Opsi publish manual di workflow tetap tersedia sebagai cadangan. Jalur manual membutuhkan variabel repo `SITE_URL` serta secrets environment production `VERCEL_TOKEN`, `VERCEL_ORG_ID` dan `VERCEL_PROJECT_ID`. Jangan gunakan publish manual sekaligus dengan deploy Git untuk commit yang sama.

Referensi [Vercel Git](https://vercel.com/docs/git), [konfigurasi build](https://vercel.com/docs/project-configuration/vercel-json), [variabel sistem](https://vercel.com/docs/environment-variables/system-environment-variables).
