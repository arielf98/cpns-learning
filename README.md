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

## Deployment melalui GitHub

Ruang SKD diterbitkan ke Cloudflare hanya melalui pipeline yang terhubung ke GitHub. Jalankan `node --test`, periksa perubahan, lalu commit dan push ke GitHub. Periksa status pipeline dan hasilnya di situs. Jangan menjalankan `wrangler deploy` atau `npm run deploy` secara manual, termasuk saat pipeline gagal.

### Migrasi D1 otomatis

Saat Workers Builds menerbitkan cabang `main` dari GitHub, perintah build di `wrangler.jsonc` memanggil `scripts/migrate-on-deploy.mjs`. Skrip menjalankan `npm run db:remote` sebelum Worker diterbitkan. D1 mencatat berkas yang sudah diterapkan di `d1_migrations`. Kegagalan migrasi menghentikan deployment. Pratinjau, pengembangan lokal dan `npm run build` melewati langkah ini.

Gunakan token Workers Builds dengan izin **D1 Edit** pada akun yang memiliki binding `DB`. Pastikan perubahan di `migrations/` termasuk dalam pemicu build. Tambahkan berkas SQL baru dengan nomor berikutnya dan jalankan `node --test` sebelum push. Migrasi harus kompatibel dengan Worker yang masih aktif karena perubahan D1 dapat bertahan jika penerbitan Worker kemudian gagal. Untuk soal bergambar baru, terbitkan aset lewat push sebelumnya.

## Penyiapan awal database dan akun

1. Jalankan `npm ci`, `npx wrangler login`, lalu `npx wrangler d1 create ruang-skd-kemenlu`.
2. Ganti ID contoh di `wrangler.jsonc` dengan ID database dari Cloudflare. Jika Wrangler menawarkan menambahkan binding secara otomatis, lewati pilihan tersebut karena binding `DB` sudah tercantum.
3. Tunggu migrasi melalui pipeline GitHub berhasil, lalu siapkan kedua akun. Ganti contoh email dan nama dengan identitas yang akan dipakai.

   ```sh
   npm run account -- --remote admin admin@example.com "Admin"
   npm run account -- --remote user peserta@example.com "Nama peserta"
   ```

4. Setelah aplikasi tersedia melalui pipeline GitHub, bagikan login peserta secara privat.

Aplikasi menyediakan satu akun per peran, tanpa pendaftaran publik. Gunakan langkah pembuatan akun yang sama bila kata sandi perlu diganti. Konfigurasi deployment menyertakan binding D1 dan aset publik. [Dokumentasi D1](https://developers.cloudflare.com/d1/reference/migrations/) · [Dokumentasi Workers Static Assets](https://developers.cloudflare.com/workers/runtime-apis/bindings/assets/)

## Materi dan penilaian

- **Belajar per materi** menyediakan latihan topik dan campuran TWK, TIU, atau TKP. Peserta memilih jumlah soal sesuai ketersediaan dan batas admin (awalnya 10, di **Admin → Bank soal → Ubah batas**). Latihan mengutamakan soal yang paling jarang muncul dalam materi tersebut. Jika putaran ini hampir habis, sesi melengkapinya dari putaran berikut tanpa mengulang soal dalam satu sesi.
- **Latih topik ini** menampilkan batas waktu saat peserta memilih jumlah soal. Durasi sesi mengikuti jatah subtes dikali jumlah soal yang tersedia untuk sesi tersebut, dibagi jumlah soal subtes, lalu dibulatkan ke detik terdekat. Misalnya, 10 soal TWK mendapat 9 menit. Hitung mundur terus berjalan saat berpindah soal atau menutup halaman. Sesi berakhir otomatis saat waktu habis. Latihan campuran tetap tanpa batas waktu.
- Gunakan **Navigasi soal** untuk melompat, menandai, dan kembali ke soal mana pun. Di semua mode latihan, setiap klik pada pilihan jawaban langsung menyimpannya di server. Peserta dapat mengubah pilihan sampai sesi selesai. Skor dan pembahasan menggunakan jawaban terakhir yang tersimpan. Pada latihan topik dan campuran, durasi per soal dijeda ketika berpindah nomor dan berhenti saat pertama kali dijawab. Peserta dapat menampilkan total durasi jawaban.
- **Baca pembahasan lengkap** membuka halaman khusus dengan soal, konsep dasar topik, penjelasan jawaban, pilihan peserta, dan sumber. Halaman ini tersedia dari hasil sesi. Migrasi `0011_pembahasan_dasar.sql` memperbarui penjelasan yang masih cocok dengan teks asli pada soal bawaan maupun paket yang sudah diimpor. Salinan soal dalam sesi terdahulu tetap utuh.
- **Latihan Subtes** di menu Belajar memberi 30 soal TWK dalam 27 menit, 35 soal TIU dalam 32 menit, atau 45 soal TKP dalam 41 menit. Peserta dapat melompat ke nomor mana saja dan mengubah jawaban sebelum sesi berakhir. Pembahasan tersedia setelah sesi selesai.
- **Latihan Bebas** di menu Belajar memungkinkan peserta mengerjakan soal dalam urutan apa pun tanpa batas waktu. Peserta dapat memilih topik atau latihan campuran. Peserta memilih jumlah soal sesuai batas latihan dan ketersediaan topik.
- **Simulasi CAT** memakai format SKD 2026 formasi umum dengan 30 TWK, 35 TIU, 45 TKP, dan 100 menit. Saat tes berlangsung, navigasi hanya menampilkan nomor dan status soal. Kategori tampil pada hasil dan pembahasan. Nilai TWK dan TIU adalah 5 untuk benar serta 0 untuk salah atau kosong. Bobot TKP berkisar dari 1 sampai 5, atau 0 apabila kosong. Ambang batas TWK, TIU, dan TKP masing-masing 65, 80, dan 166. Kelulusan resmi CPNS juga mempertimbangkan peringkat sesuai formasi. [Kepmen PANRB No. 674 Tahun 2026](https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf) · [Portal e-CASN Kemenlu](https://e-casn.kemlu.go.id/pages/tahapan)
- **Bank bawaan** berisi 243 soal latihan aktif, yaitu 70 TWK, 78 TIU, dan 95 TKP. Label *Kisi-kisi 2026* merujuk cakupan resmi. Label *Pola 2024* merujuk cakupan seleksi dan contoh latihan publik tahun 2024. Label *Tryout publik* merujuk pola dari contoh tryout yang dapat dibuka publik. Tautan sumber tersedia di bank soal dan pembahasan. Sejumlah soal situasional memakai konteks layanan konsuler dan kerja perwakilan. [Kisi-kisi 2026](https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf) · [Contoh 2024 dari detikEdu](https://www.detik.com/edu/detikpedia/d-7581288/50-contoh-soal-skd-cpns-2024-lengkap-ada-twk-dan-tkp) · [Contoh 2024 dari Tirto](https://tirto.id/soal-latihan-tkp-skd-cpns-dan-kunci-jawabannya-gPqX) · [Ambis](https://ambis.id/blog/soal-skd-cpns-2026-dan-pembahasan) · [JawabBenar](https://jawabbenar.com/tryout/cpns/)
- **Admin** dapat memfilter soal menurut rujukan serta menambah, mengedit, mengarsipkan, mengaktifkan kembali, dan merotasi soal. Rotasi mengutamakan soal aktif di luar paket sebelumnya dan mencampur rujukan yang tersedia. Latihan CAT dapat dimulai jika tersedia sedikitnya 30 TWK, 35 TIU, dan 45 TKP aktif. Sesi menyimpan salinan soalnya sehingga hasil dan pembahasan sesuai dengan soal yang tampil saat sesi itu dibuka.

## Impor bank soal

Di akun admin, buka **Bank soal → Impor soal** dan unggah satu file JSON UTF-8. Gunakan [contoh JSON](public/contoh-impor-soal.json) sebagai template saat meminta AI membuat soal. Satu file dapat memuat 1–500 soal dengan ukuran maksimal 512 KB.

- Isi `questions` dengan daftar soal. Setiap soal berisi `category` (`TWK`, `TIU`, atau `TKP`), `topic`, `source` (`Mandiri`, `2024`, `2026`, atau `Tryout`), `prompt`, `options`, `weights`, dan `explanation`. Gunakan `referenceUrl` untuk menambahkan tautan HTTPS opsional.
- **Semua soal figural dan Penalaran Matriks wajib memakai PNG sejak dibuat.** Buat diagram yang memuat pola atau kisi dan pilihan A–E di `public/figural/`. Terbitkan gambar sebelum menambahkan soal, lalu isi `imagePath` di JSON atau kolom **Diagram PNG** di formulir admin, misalnya `/figural/tiu-019.png`. Periksa keterbacaan pada layar ponsel. Isi `options` dengan deskripsi dan `weights` dengan bobot yang sesuai urutan A–E pada gambar. Urutan ini dipertahankan saat latihan dan CAT.
- Tulis pembahasan yang bisa diikuti pemula. Jelaskan istilah atau aturan, tunjukkan cara menerapkannya pada soal, lalu bahas kekeliruan umum atau perbedaan dua respons terbaik. Pisahkan langkah dengan baris baru. Rujuk isi pilihan karena urutannya diacak pada soal teks.
- Tulis lima pilihan berbeda dalam urutan A–E. Untuk TWK dan TIU, beri bobot 5 pada jawaban benar dan 0 pada yang lain. Untuk TKP, gunakan setiap angka 1–5 tepat sekali, dengan 5 untuk respons terbaik.
- Impor melewati soal teks dengan pertanyaan dan kategori yang sama, soal bergambar yang memakai diagram dan kategori yang sama, serta varian yang diarsipkan melalui kurasi. Jika ada isian yang tidak valid, dialog menampilkan nomor soal yang harus diperbaiki dan seluruh unggahan batal disimpan.

[Paket tambahan pertama](bank-soal/skd-400.json) berisi 228 soal hasil audit, yaitu 78 TWK, 36 TIU, dan 114 TKP, termasuk 3 soal TIU dengan diagram. Tautan rujukan pada setiap soal dapat dibuka pada pembahasan.

Paket berikutnya menambah 115 soal hasil audit, yaitu 67 TWK, 42 TIU, dan 6 TKP, termasuk 3 soal TIU dengan diagram. Kurasi menyisakan satu perwakilan ketika perbedaannya hanya angka, nama, atau latar dengan cara penyelesaian yang sama. [Bagian 1](bank-soal/skd-menuju-2000-1.json) · [Bagian 2](bank-soal/skd-menuju-2000-2.json) · [Bagian 3](bank-soal/skd-menuju-2000-3.json) · [Bagian 4](bank-soal/skd-menuju-2000-4.json)

Tiga paket lanjutan memuat [40 soal lintas kategori](bank-soal/skd-2026-penalaran-dan-kasus-01.json), [35 soal TIU](bank-soal/skd-2026-tiu-penalaran-02.json), dan [20 soal TIU sulit](bank-soal/skd-2026-tiu-sulit-03.json). Setelah delapan paket diimpor, bank berisi 681 soal aktif, masing-masing 227 per kategori.

## Kurasi SKD 2026

[Migrasi 0012](migrations/0012_kurasi_skd_2026.sql) menambahkan 18 soal per kategori ke bank bawaan dan memperbarui 36 soal jika naskah asalnya masih utuh. Publikasikan tiga PNG `skd26-jejak`, `skd26-bingkai` dan `skd26-batang` sebelum menerapkan migrasi. Paket JSON sudah memuat revisi yang sama. Sesi sebelumnya tetap memakai salinan masing-masing.

Ke-54 soal latihan orisinal mencakup 10 topik TIU, 5 TWK, dan 6 TKP sesuai [Kepmen PANRB 674/2026, halaman 15–18](https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=15). Setiap soal menyertakan rujukan cakupan atau materi. Penulis latihan menyusun kunci dan bobot TKP sendiri.

Jalankan `node --test` untuk memeriksa paket, bobot, gambar, keunikan naskah, jawaban terbaik, dan kombinasi pilihan. Untuk menilai kemiripan makna, baca juga premis, langkah penyelesaian dan alasan pemilihan jawaban pada pasangan yang dekat. Ganti soal apabila perbedaannya hanya angka, nama, atau latar.
