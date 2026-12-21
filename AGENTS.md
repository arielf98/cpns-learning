# Ruang SKD

## Deployment

- Gunakan hanya pipeline yang terhubung ke GitHub untuk menerbitkan aplikasi dan aset.
- Saat diminta deploy, jalankan `node --test`, periksa perubahan, lalu commit dan push perubahan yang diminta ke GitHub. Verifikasi hasil pipeline sebelum menyatakan deployment berhasil.
- Jangan deploy langsung dengan Wrangler, termasuk lewat `wrangler deploy`, `npm run deploy`, atau perintah lain yang melewati pipeline.
- Jika pipeline gagal, periksa penyebabnya dan perbaiki melalui GitHub. Jika statusnya tidak dapat diverifikasi, sampaikan keterbatasan itu.
- Migrasi D1 produksi berjalan otomatis melalui Workers Builds pada cabang `main`. Tambahkan berkas SQL baru di `migrations/` dan verifikasi hasilnya setelah push. Jangan jalankan migrasi produksi secara manual.
