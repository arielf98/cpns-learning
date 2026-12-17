# Ruang SKD

Platform latihan privat untuk satu admin dan satu peserta CPNS Kemenlu. Antarmuka memakai HTML, CSS, dan JavaScript. API berjalan di Cloudflare Workers, data disimpan di D1, dan berkas publik dilayani melalui Workers Static Assets.

## Jalankan secara lokal

Gunakan Node.js 22 atau lebih baru.

```sh
npm ci
npm run db:local
npm run dev
```

Buka [http://127.0.0.1:8787](http://127.0.0.1:8787) dan gunakan tombol pratinjau peserta atau admin. Kedua peran menggunakan database lokal yang sama, sehingga aktivitas peserta akan terlihat di akun admin. Tombol pratinjau hanya muncul saat menjalankan server lokal dalam mode demo. Untuk mencoba alur dengan akun lokal sendiri:

```sh
npm run account -- --local admin admin@example.com "Admin"
npm run account -- --local user peserta@example.com "Nama peserta"
```

Perintah akun menghasilkan kata sandi acak dan menampilkannya sekali di terminal. Jika perintah dijalankan lagi untuk peran yang sama, kata sandi diperbarui dan semua sesinya berakhir.

## Deploy ke Cloudflare

1. Jalankan `npm ci`, `npx wrangler login`, lalu `npx wrangler d1 create ruang-skd-kemenlu`.
2. Ganti ID contoh di `wrangler.jsonc` dengan ID database dari Cloudflare. Jika Wrangler menawarkan menambahkan binding secara otomatis, lewati pilihan tersebut karena binding `DB` sudah tercantum.
3. Jalankan migrasi dan siapkan kedua akun. Ganti contoh email dan nama dengan identitas yang akan dipakai.

   ```sh
   npm run db:remote
   npm run account -- --remote admin admin@example.com "Admin"
   npm run account -- --remote user peserta@example.com "Nama peserta"
   ```

4. Jalankan `npm run build` untuk memeriksa bundel dan `npm run deploy` untuk menerbitkan Worker. Buka URL yang dicetak Wrangler dan bagikan login peserta secara privat.

Aplikasi menyediakan satu akun per peran, tanpa pendaftaran publik. Gunakan langkah pembuatan akun yang sama bila kata sandi perlu diganti. Konfigurasi deployment menyertakan binding D1 dan aset publik. [Dokumentasi D1](https://developers.cloudflare.com/d1/reference/migrations/) · [Dokumentasi Workers Static Assets](https://developers.cloudflare.com/workers/runtime-apis/bindings/assets/)

## Materi dan penilaian

- **Belajar** menyediakan ringkasan topik, hingga 10 soal per sesi, pembahasan setiap jawaban, dan durasi per soal. Durasi dihitung dari saat soal dibuka hingga jawaban diperiksa, termasuk saat halaman ditinggalkan. Peserta dapat menampilkan jumlah durasi jawaban.
- **Simulasi CAT** memakai aturan SKD 2026 kebutuhan umum, yaitu 30 TWK, 35 TIU, 45 TKP, dan 100 menit. Nilai TWK dan TIU adalah 5 untuk jawaban benar serta 0 untuk salah atau kosong. Bobot TKP berkisar antara 1 dan 5, atau 0 apabila kosong. Ambang batas latihan masing-masing 65, 80, dan 166. Kelulusan resmi CPNS juga mempertimbangkan peringkat sesuai formasi. [Kepmen PANRB No. 674 Tahun 2026](https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf) · [Portal e-CASN Kemenlu](https://e-casn.kemlu.go.id/pages/tahapan)
- **Bank awal** memuat 134 soal latihan orisinal, yaitu 35 TWK, 45 TIU, dan 54 TKP. Label *Pola 2024* menunjukkan latihan yang merujuk cakupan seleksi terdahulu. Label *Kisi-kisi 2026* merujuk cakupan pada Kepmen PANRB tahun berjalan. Soal aktual ujian belum tersedia sebagai sumber publik terverifikasi. Sejumlah soal situasional memakai konteks layanan konsuler dan kerja perwakilan. [Kepmen PANRB No. 321 Tahun 2024](https://jdih.menpan.go.id/dokumen-hukum/keputusan-menteri-pendayagunaan-aparatur-negara-dan-reformasi-birokrasi-nomor-321-tahun-2024-tentang-1851) · [FAQ portal CAT BKN](https://cat.bkn.go.id/faq?page=20)
- **Admin** dapat menambah, mengedit, mengarsipkan, mengaktifkan kembali, serta merotasi soal. Rotasi mengutamakan soal aktif di luar paket sebelumnya sambil mencampur kedua rujukan. Latihan CAT dapat dimulai jika tersedia sedikitnya 30 TWK, 35 TIU, dan 45 TKP aktif. Sesi menyimpan salinan soalnya sehingga hasil dan pembahasan tetap sesuai dengan soal yang dilihat peserta.
