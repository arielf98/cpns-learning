-- Kurasi SKD 2026. Ubah hanya naskah yang masih persis sama dengan versi asal.

-- Riwayat dan soal yang disalin ke sesi peserta tetap utuh.

UPDATE questions
SET prompt = 'Tentukan hasil untuk pasangan kedua dengan memeriksa posisi lingkaran serta ujung segitiga.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Analogi figural'
  AND source IS '2024'
  AND prompt IS 'Terapkan perubahan pada pasangan contoh. Gambar mana yang melengkapi pasangan di kanan?'
  AND json(options) IS '["Segitiga ke kiri, lingkaran isi","Lingkaran isi, segitiga ke kanan","Segitiga ke kanan, lingkaran isi","Lingkaran kosong, segitiga ke kiri","Lingkaran isi, segitiga ke kiri"]'
  AND json(weights) IS '[0,0,0,0,5]'
  AND explanation IS 'Catat dua ciri yang terpisah, yaitu urutan benda dan arah ujung segitiga. Setengah putaran mengubah kanan menjadi kiri. Setelah bertukar posisi, lingkaran berada di depan dan tetap berisi. Opsi dengan urutan benar tetapi ujung segitiga masih ke kanan belum memenuhi aturan.'
  AND reference_url IS 'https://jdih.menpan.go.id/dokumen-hukum/keputusan-menteri-pendayagunaan-aparatur-negara-dan-reformasi-birokrasi-nomor-321-tahun-2024-tentang-1851'
  AND image_path IS '/figural/tiu-018.png'
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Tentukan hasil untuk pasangan kedua dengan memeriksa posisi lingkaran serta ujung segitiga.' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Gunakan contoh untuk menentukan tampilan akhir tiga lambang pada bagian kanan. Pilih panel yang semua unsurnya sesuai.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Analogi figural'
  AND source IS '2026'
  AND prompt IS 'Gambar mana yang melengkapi pasangan di kanan sesuai contoh?'
  AND json(options) IS '["Persegi isi, belah ketupat isi, lingkaran isi","Lingkaran isi, belah ketupat kosong, persegi isi","Lingkaran isi, belah ketupat isi, persegi isi","Belah ketupat isi, lingkaran isi, persegi isi","Lingkaran kosong, belah ketupat isi, persegi kosong"]'
  AND json(weights) IS '[0,0,5,0,0]'
  AND explanation IS 'Bandingkan contoh sebelum dan sesudah dari posisi pertama hingga terakhir. Tidak ada simbol yang berpindah. Yang berubah hanya bagian dalam bentuk. Pertahankan urutan lingkaran, belah ketupat, persegi dan pastikan ketiganya berisi.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS '/figural/tiu-019.png'
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Gunakan contoh untuk menentukan tampilan akhir tiga lambang pada bagian kanan. Pilih panel yang semua unsurnya sesuai.' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Tiga bentuk pada contoh berpindah tempat. Jika perpindahan yang sama dipakai kembali, urutan apa yang terbaca dari kiri?'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Analogi figural'
  AND source IS '2026'
  AND prompt IS 'Susunan mana yang melengkapi pasangan di kanan jika aturan pada contoh diterapkan?'
  AND json(options) IS '["Segitiga, lingkaran, belah ketupat","Belah ketupat, segitiga, lingkaran","Lingkaran, segitiga, belah ketupat","Segitiga, belah ketupat, lingkaran","Belah ketupat, lingkaran, segitiga"]'
  AND json(weights) IS '[5,0,0,0,0]'
  AND explanation IS 'Beri nomor 1, 2, 3 pada simbol awal. Hasil contoh memiliki urutan 3, 1, 2. Ini berbeda dari membalik seluruh urutan menjadi 3, 2, 1. Pada soal, pindahkan segitiga ke awal, lalu baca lingkaran dan belah ketupat dalam urutan semula.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS '/figural/tiu-020.png'
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Tiga bentuk pada contoh berpindah tempat. Jika perpindahan yang sama dipakai kembali, urutan apa yang terbaca dari kiri?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Kupon angkutan selalu dijual untuk empat kali naik. Nara akan naik 19 kali dan tidak memiliki kupon lama. Berapa kupon paling sedikit yang ia beli dan berapa perjalanan yang belum terpakai setelahnya?',
    options = '["5 kupon, sisa 1 perjalanan","5 kupon, sisa 3 perjalanan","4 kupon, sisa 1 perjalanan","4 kupon, sisa 3 perjalanan","6 kupon, sisa 5 perjalanan"]',
    weights = '[5,0,0,0,0]',
    explanation = 'Bagi 19 dengan 4. Hasil 4 sisa 3 berarti empat kupon baru menutup 16 perjalanan. Untuk tiga perjalanan berikutnya diperlukan satu kupon tambahan.
Lima kupon memberi 20 kesempatan naik. Sisa hak naik adalah 20 − 19 = 1. Enam kupon memang menyisakan lima perjalanan, tetapi jumlah kupon itu melebihi kebutuhan minimum.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Soal cerita'
  AND source IS '2026'
  AND prompt IS 'Dalam sebuah skema ongkos, satu kupon mencakup 4 perjalanan dan tidak dapat dibeli satuan. Nara perlu 19 perjalanan. Berapa perjalanan akan tersisa dari kupon minimum yang perlu dibelinya?'
  AND json(options) IS '["0","1","2","3","4"]'
  AND json(weights) IS '[0,5,0,0,0]'
  AND explanation IS 'Bagi 19 dengan 4 untuk melihat kebutuhan kupon utuh. Hasilnya 4 sisa 3. Tiga perjalanan yang belum tertutup itu mengharuskan pembelian satu kupon tambahan. Kupon terakhir memberi empat perjalanan dan hanya tiga yang terpakai.
Empat kupon hanya mencakup 16 perjalanan. Lima kupon mencakup 20 perjalanan, jadi tersisa satu.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Kupon angkutan selalu dijual untuk empat kali naik. Nara akan naik 19 kali dan tidak memiliki kupon lama. Berapa kupon paling sedikit yang ia beli dan berapa perjalanan yang belum terpakai setelahnya?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'P adalah 18% dari 250. Q adalah 45% dari 100. Manakah pernyataan yang tepat tentang dua besaran itu?',
    options = '["Q melebihi P sebanyak 27","Keduanya bernilai 18","P melebihi Q sebanyak 27","Keduanya bernilai 45","Q bernilai 2,5 kali P"]',
    weights = '[0,0,0,5,0]',
    reference_url = 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Perbandingan kuantitatif'
  AND source IS '2024'
  AND prompt IS 'P adalah 18% dari 250. Q adalah 45% dari 100. Pernyataan mana yang benar?'
  AND json(options) IS '["P = Q + 5","Q = P + 5","P = Q","P = 2Q","Q = 2P"]'
  AND json(weights) IS '[0,0,5,0,0]'
  AND explanation IS 'Persen berarti per seratus. Tulis P sebagai 18/100 × 250 dan Q sebagai 45/100 × 100. Pada P, 250 ÷ 100 = 2,5 sehingga 18 × 2,5 = 45. Pada Q, pembagian dan perkalian dengan 100 saling meniadakan. Persentase yang lebih besar bisa menghasilkan nilai sama jika nilai awalnya lebih kecil.'
  AND reference_url IS 'https://jdih.menpan.go.id/dokumen-hukum/keputusan-menteri-pendayagunaan-aparatur-negara-dan-reformasi-birokrasi-nomor-321-tahun-2024-tentang-1851'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'P adalah 18% dari 250. Q adalah 45% dari 100. Manakah pernyataan yang tepat tentang dua besaran itu?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Seorang perancang mengubah deretan lambang menjadi cap seperti contoh. Manakah cap yang sesuai untuk deretan terakhir?'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Analogi figural'
  AND source IS '2026'
  AND prompt IS 'Pilih hasil perubahan pada gambar di kanan dengan mengikuti aturan pada contoh.'
  AND json(options) IS '["Belah ketupat isi, lingkaran kosong, persegi isi","Persegi kosong, lingkaran isi, belah ketupat kosong","Persegi isi, lingkaran isi, belah ketupat isi","Belah ketupat isi, lingkaran isi, persegi kosong","Persegi isi, lingkaran kosong, belah ketupat isi"]'
  AND json(weights) IS '[0,0,0,0,5]'
  AND explanation IS 'Kerjakan satu aturan setiap kali. Balik dulu urutan bentuk hingga persegi berada di depan dan belah ketupat di belakang. Sekarang balik warna bagian dalam setiap simbol. Lingkaran di tengah harus kosong sementara bentuk di kedua ujung berisi.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS '/figural/tiu-051.png'
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Seorang perancang mengubah deretan lambang menjadi cap seperti contoh. Manakah cap yang sesuai untuk deretan terakhir?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Deret ini ditulis per kelompok tiga bilangan. Dua bilangan pembuka setiap kelompok masing-masing membentuk barisan dengan kenaikan tetap. Bilangan penutup selalu hasil satu operasi dasar yang sama antara keduanya. Lengkapi kelompok terakhir. (3, 8, 24), (5, 7, 35), (7, 6, 42), (…, …, …).',
    options = '["9, 5, 49","9, 7, 63","9, 5, 45","9, 5, 14","8, 5, 40"]',
    weights = '[0,0,5,0,0]',
    explanation = 'Baca kolom pertama ke bawah. Nilainya 3, 5, 7 sehingga kenaikan 2 membawa kita ke 9. Kolom kedua 8, 7, 6 turun satu menjadi 5.
Dalam setiap kelompok, 3 × 8 = 24, 5 × 7 = 35, dan 7 × 6 = 42. Jadi penutup yang dicari ialah 9 × 5 = 45. Memakai penjumlahan menghasilkan 14 tetapi gagal pada semua kelompok contoh.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Deret angka'
  AND source IS 'Tryout'
  AND prompt IS 'Deret dua aturan bergantian: 2, 5, 6, 10, 12, 20, 20, 40, …. Dua bilangan berikutnya adalah …'
  AND json(options) IS '["30 dan 60","36 dan 80","30 dan 45","30 dan 80","28 dan 80"]'
  AND json(weights) IS '[0,0,0,5,0]'
  AND explanation IS 'Baca posisi 1, 3, 5, 7 sebagai satu deret dan posisi 2, 4, 6, 8 sebagai deret lain. Ganjil dan genap di sini menunjuk nomor posisi. Setelah 20 di posisi ke-7, selisih naik dari 8 ke 10. Setelah 40 di posisi ke-8, pengalinya tetap 2.
Posisi ganjil membentuk 2, 6, 12, 20, lalu 30 dengan selisih 4, 6, 8, dan 10. Posisi genap berlipat dua, sehingga sesudah 40 adalah 80.'
  AND reference_url IS 'https://jawabbenar.com/tryout/cpns/'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Deret ini ditulis per kelompok tiga bilangan. Dua bilangan pembuka setiap kelompok masing-masing membentuk barisan dengan kenaikan tetap. Bilangan penutup selalu hasil satu operasi dasar yang sama antara keduanya. Lengkapi kelompok terakhir. (3, 8, 24), (5, 7, 35), (7, 6, 42), (…, …, …).' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Kurir berangkat dari A ke E. Jalur dua arah dan waktu tempuh dalam menit ialah A–B (6), A–C (3), C–B (2), B–D (4), C–D (9), D–E (3), dan B–E (8). Tanpa berhenti, rute mana yang paling cepat?',
    options = '["A–C–B–E","A–B–E","A–C–B–D–E","A–C–D–E","A–B–D–E"]',
    weights = '[0,0,5,0,0]'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Soal cerita'
  AND source IS '2026'
  AND prompt IS 'Kurir dapat melewati jalur dua arah berikut dengan waktu tempuh dalam menit. A–B (6), A–C (3), C–B (2), B–D (4), C–D (9), D–E (3), dan B–E (8). Tanpa waktu singgah, berapa menit tercepat dari A ke E?'
  AND json(options) IS '["13","12","20","15","14"]'
  AND json(weights) IS '[0,5,0,0,0]'
  AND explanation IS 'Ke B lebih cepat lewat C, yaitu 3 + 2 = 5 menit. Ke D paling cepat lewat B sehingga perlu 5 + 4 = 9 menit. E bisa dicapai dari B dalam total 5 + 8 = 13 menit atau dari D dalam 9 + 3 = 12 menit. Jalur tercepat adalah A–C–B–D–E.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Kurir berangkat dari A ke E. Jalur dua arah dan waktu tempuh dalam menit ialah A–B (6), A–C (3), C–B (2), B–D (4), C–D (9), D–E (3), dan B–E (8). Tanpa berhenti, rute mana yang paling cepat?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Untuk mencari banyak nol di ujung hasil kali 1 × 2 × … × 80, Ratna hanya menghitung kelipatan 5 dan mendapat 16. Koreksi mana yang tepat?',
    options = '["Tambahkan 8 nol karena setiap kelipatan 10 memuat satu faktor 2","Pertahankan 16 nol karena kelipatan 25 sudah masuk hitungan","Tambahkan 1 nol karena 25 adalah satu-satunya pangkat 5 di atas 5 yang muncul","Tambahkan 3 nol karena tiga kelipatan 25 menyumbang faktor 5 kedua","Kurangi 3 nol karena kelipatan 25 ikut terhitung dua kali"]',
    weights = '[0,0,0,5,0]'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Berhitung'
  AND source IS '2026'
  AND prompt IS 'Tanpa menuliskan seluruh hasil perkalian 1 × 2 × 3 × … × 80, tentukan banyak angka nol berturut-turut di ujung kanan hasilnya.'
  AND json(options) IS '["20","18","16","8","19"]'
  AND json(weights) IS '[0,0,0,0,5]'
  AND explanation IS 'Setiap nol di ujung membutuhkan satu pasangan faktor 2 dan 5. Faktor 2 lebih banyak sehingga cukup hitung faktor 5. Ada 16 kelipatan 5, termasuk 25, 50, dan 75 yang masing-masing menyumbang satu faktor 5 tambahan. Belum ada kelipatan 125. Totalnya 16 + 3 = 19.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Untuk mencari banyak nol di ujung hasil kali 1 × 2 × … × 80, Ratna hanya menghitung kelipatan 5 dan mendapat 16. Koreksi mana yang tepat?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Temukan cara memindahkan enam simbol dari susunan awal ke petak hasil. Gunakan pasangan lengkap sebagai acuan.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Analogi figural'
  AND source IS '2026'
  AND prompt IS 'Terapkan aturan perubahan pada contoh ke panel di sebelah kanan. Pilih susunan yang tepat.'
  AND json(options) IS '["Baris atas bintang, belah ketupat, persegi","Baris atas lingkaran, persegi, bintang","Baris atas belah ketupat kosong, segitiga, belah ketupat isi","Baris atas bintang, persegi, lingkaran","Baris atas belah ketupat isi, segitiga, belah ketupat kosong"]'
  AND json(weights) IS '[0,0,0,5,0]'
  AND explanation IS 'Bayangkan mengambil kolom pertama dari atas ke bawah lalu menyusunnya dari kiri ke kanan. Simbol paling atas menjadi yang paling kiri. Ulangi pada kolom berikutnya dan pertahankan bentuk serta isi simbol.
Kolom kiri berisi ★, ■, ○ dari atas ke bawah. Ketiganya menjadi baris pertama. Kolom kanan ◇, △, ◆ menjadi baris kedua. Membaca dari bawah ke atas akan membalik urutan isi setiap kolom.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17'
  AND image_path IS '/figural/skd26-tiu02-33.png'
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Temukan cara memindahkan enam simbol dari susunan awal ke petak hasil. Gunakan pasangan lengkap sebagai acuan.' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Pemandu kunjungan pengadilan mengatakan bahwa lembaga yang mengadili tingkat kasasi juga memutus pembubaran partai politik. Bagaimana memperbaiki keterangannya sesuai pembagian wewenang dalam UUD 1945?',
    options = '["Kasasi di Komisi Yudisial dan pembubaran partai di Mahkamah Konstitusi","Kasasi di Mahkamah Konstitusi dan pembubaran partai di Mahkamah Agung","Kasasi di Mahkamah Agung dan pembubaran partai di pengadilan tinggi","Kasasi di Mahkamah Agung dan pembubaran partai di Mahkamah Konstitusi","Kasasi di pengadilan tinggi dan pembubaran partai di Komisi Pemilihan Umum"]',
    weights = '[0,0,0,5,0]',
    explanation = 'Pisahkan dua tugas yang disebut pemandu. Kasasi adalah pemeriksaan perkara pada tingkat yang oleh Pasal 24A ayat (1) diserahkan kepada Mahkamah Agung. Ingat kata kuncinya, yaitu tingkat kasasi.
Untuk tugas kedua, cari objek putusannya. Pembubaran partai politik disebut tersendiri dalam Pasal 24C ayat (1) sebagai wewenang Mahkamah Konstitusi. Mengingat lembaga yang pertama saja belum cukup untuk memilih pasangan yang tepat.'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Empat konsensus'
  AND source IS '2026'
  AND prompt IS 'Aturan layanan daerah bertentangan dengan undang-undang yang menjadi rujukannya. Lembaga yang berwenang menguji peraturan di bawah undang-undang terhadap undang-undang adalah …'
  AND json(options) IS '["Mahkamah Konstitusi","Mahkamah Agung","Dewan Perwakilan Daerah","Komisi Yudisial","Badan Pemeriksa Keuangan"]'
  AND json(weights) IS '[0,5,0,0,0]'
  AND explanation IS 'Pasal 24A ayat 1 membedakan pengujian oleh MA dari kewenangan MK atas undang-undang terhadap UUD.
Susun dua tingkat aturan yang dibandingkan. Jika yang diuji adalah peraturan di bawah undang-undang dengan undang-undang sebagai ukurannya, pemeriksanya MA. Cek kedua tingkat itu sebelum memilih.'
  AND reference_url IS 'https://jdih.dpr.go.id/index/uu1945'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Pemandu kunjungan pengadilan mengatakan bahwa lembaga yang mengadili tingkat kasasi juga memutus pembubaran partai politik. Bagaimana memperbaiki keterangannya sesuai pembagian wewenang dalam UUD 1945?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Seorang pemohon mempersoalkan isi pasal dalam undang-undang karena dianggap melanggar UUD 1945. Ia hendak mengajukannya ke Mahkamah Agung (MA). Koreksi mana yang tepat terhadap pilihan forum itu?',
    options = '["Ajukan ke MK karena objeknya undang-undang dan batu ujinya UUD","Tetap ke MA karena semua pengujian peraturan berada di bawah MA","Ajukan ke KY karena keberatan menyangkut penerapan hukum","Tetap ke MA jika undang-undang berlaku di lebih dari satu provinsi","Ajukan ke MPR karena lembaga itu berwenang mengubah UUD"]',
    weights = '[5,0,0,0,0]',
    explanation = 'Batu uji berarti aturan yang dipakai untuk menilai aturan lain. Pasal 24C ayat (1) menempatkan pengujian undang-undang terhadap UUD pada Mahkamah Konstitusi (MK).
MA menangani pengujian peraturan di bawah undang-undang terhadap undang-undang. Luas wilayah berlakunya peraturan tidak menentukan pilihan forum.'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Empat konsensus'
  AND source IS '2026'
  AND prompt IS 'Siapa yang berwenang menguji undang-undang terhadap Undang-Undang Dasar sesuai Pasal 24C ayat 1?'
  AND json(options) IS '["Komisi Yudisial","Mahkamah Konstitusi","Dewan Pertimbangan Presiden","Mahkamah Agung","Dewan Perwakilan Daerah"]'
  AND json(weights) IS '[0,5,0,0,0]'
  AND explanation IS 'MK menguji undang-undang terhadap UUD pada tingkat pertama dan terakhir dengan putusan final.
Temukan kata “undang-undang” sebagai objek dan UUD sebagai ukuran pengujian. Pasangan itulah penanda kewenangan MK. Untuk peraturan di bawah undang-undang, periksa kembali peran MA.'
  AND reference_url IS 'https://jdih.dpr.go.id/index/uu1945'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Seorang pemohon mempersoalkan isi pasal dalam undang-undang karena dianggap melanggar UUD 1945. Ia hendak mengajukannya ke Mahkamah Agung (MA). Koreksi mana yang tepat terhadap pilihan forum itu?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Jadwal pentas sudah diumumkan. Ternyata aula mendadak tidak dapat dipakai. Penyunting ingin menggabungkan kedua informasi menjadi satu kalimat yang menekankan bahwa keadaan berlawanan dengan perkiraan. Pilih hasilnya.',
    options = '["Jadwal pentas sudah diumumkan jika aula mendadak tidak dapat dipakai.","Jadwal pentas sudah diumumkan agar aula mendadak tidak dapat dipakai.","Jadwal pentas sudah diumumkan karena aula mendadak tidak dapat dipakai.","Jadwal pentas sudah diumumkan sehingga aula mendadak tidak dapat dipakai.","Jadwal pentas sudah diumumkan, tetapi aula mendadak tidak dapat dipakai."]',
    weights = '[0,0,0,0,5]',
    explanation = 'Pengumuman jadwal membuat pembaca menduga tempatnya siap. Kabar bahwa aula mendadak tidak dapat dipakai berlawanan dengan dugaan itu. Gunakan “tetapi” untuk mempertemukan dua bagian kalimat yang bertentangan.
“Karena” dan “sehingga” menambahkan hubungan sebab dan akibat. “Agar” menyatakan tujuan, sedangkan “jika” memperkenalkan syarat.',
    reference_url = 'https://ejaan.kemendikdasmen.go.id/eyd/penggunaan-tanda-baca/tanda-koma/'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Bahasa Indonesia'
  AND source IS '2026'
  AND prompt IS 'Kata penghubung mana yang paling tepat? “Jadwal semula sudah diumumkan. …, jadwal itu berubah setelah aula tidak dapat digunakan.”'
  AND json(options) IS '["Namun","Oleh sebab itu","Bahkan","Selain itu","Dengan demikian"]'
  AND json(weights) IS '[5,0,0,0,0]'
  AND explanation IS 'Namun menyatakan pertentangan antara jadwal semula dan keadaan yang berubah.
Periksa apakah keadaan kedua sesuai dengan dugaan dari kalimat pertama. Bila jadwal yang sudah dibuat ternyata berubah, penghubung pertentangan memperlihatkan perubahan arah informasi itu.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Jadwal pentas sudah diumumkan. Ternyata aula mendadak tidak dapat dipakai. Penyunting ingin menggabungkan kedua informasi menjadi satu kalimat yang menekankan bahwa keadaan berlawanan dengan perkiraan. Pilih hasilnya.' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Seorang editor memeriksa frasa tentang identitas bangsa di laporan lokakarya. Kalimat mana yang menempatkan huruf kapital pada unsur yang tepat?'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Bahasa Indonesia'
  AND source IS '2026'
  AND prompt IS 'Siapkan penulisan kebangsaan yang sesuai huruf kapital.'
  AND json(options) IS '["seminar ini membahas Kebudayaan bangsa Indonesia.","Pameran itu mengenalkan kebudayaan Bangsa Indonesia.","Lokakarya itu membahas kebudayaan bangsa Indonesia.","Diskusi itu mengulas Kebudayaan Bangsa Indonesia.","Festival itu menampilkan kebudayaan bangsa indonesia."]'
  AND json(weights) IS '[0,0,5,0,0]'
  AND explanation IS 'Huruf kapital dipakai pada nama bangsa, yaitu Indonesia. Kata bangsa adalah kata umum.
Dalam frasa “bangsa Indonesia”, Indonesia membedakan bangsa yang dimaksud dari bangsa lain. Karena itu kapital diletakkan pada I. Aturan yang sama terlihat pada frasa “bahasa Indonesia”.'
  AND reference_url IS 'https://badanbahasa.kemendikdasmen.go.id/resource/doc/files/SK_EYD_Edisi_V_16082022.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Seorang editor memeriksa frasa tentang identitas bangsa di laporan lokakarya. Kalimat mana yang menempatkan huruf kapital pada unsur yang tepat?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Sistem akan mengirim peringatan ke seluruh penumpang bila dermaga berubah. Data hanya menunjukkan enam orang belum membaca pesan. Informasi tambahan mana yang cukup untuk memastikan dermaga tidak berubah, dengan asumsi aturan selalu dipenuhi?',
    options = '["Seorang penumpang tidak membuka telepon sepanjang hari","Enam orang belum membalas notifikasi","Setidaknya satu penumpang tidak dikirimi peringatan","Satu telepon tidak tersambung ke jaringan saat keberangkatan","Sebagian besar penumpang tetap datang ke dermaga lama"]',
    weights = '[0,0,5,0,0]',
    explanation = 'Bedakan tindakan mengirim dari menerima, membaca, dan membalas. Keempat hal itu bisa terjadi pada waktu berbeda. Tidak adanya tanda baca pesan masih sejalan dengan pengiriman kepada semua penumpang.
Jika satu orang saja tidak dikirimi peringatan, akibat wajib dari perubahan dermaga gagal terjadi. Dengan aturan yang selalu berlaku, perubahan itu mustahil.',
    reference_url = 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=16'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Silogisme'
  AND source IS '2026'
  AND prompt IS 'Jika angkutan dipindah, semua penumpang terdaftar dikirimi notifikasi. Sebagian yang terdaftar mengonfirmasi tidak dikirimi notifikasi. Apa simpulannya dari premis itu?'
  AND json(options) IS '["Angkutan tidak dipindah.","Angkutan dipindah dua kali.","Tidak ada penumpang yang terdaftar.","Semua penumpang tidak dikirimi notifikasi.","Sistem pendaftaran ditutup."]'
  AND json(weights) IS '[5,0,0,0,0]'
  AND explanation IS 'Anggap angkutan benar-benar dipindah. Akibatnya, seorang pun yang terdaftar tidak boleh terlewat dari pengiriman. Fakta tentang penumpang yang terlewat bertentangan dengan akibat wajib itu, sehingga anggapan awal gugur.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Sistem akan mengirim peringatan ke seluruh penumpang bila dermaga berubah. Data hanya menunjukkan enam orang belum membaca pesan. Informasi tambahan mana yang cukup untuk memastikan dermaga tidak berubah, dengan asumsi aturan selalu dipenuhi?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Tiga pemeriksa masing-masing harus menerima satu tugas berbeda. Nia bisa mengerjakan P atau R, Hadi bisa Q atau R, dan Tio bisa P atau Q. Berapa pembagian tugas yang mungkin dan bagaimana perubahan tugas Tio jika Nia beralih dari P ke R?',
    options = '["Dua pembagian, Tio tetap di Q","Satu pembagian, Tio harus mengerjakan P","Dua pembagian, Tio beralih dari Q ke P","Tiga pembagian, Tio beralih dari P ke Q","Tiga pembagian, Tio bisa tetap di P"]',
    weights = '[0,0,5,0,0]',
    explanation = 'Pisahkan seluruh kemungkinan menurut tugas Nia. Jika Nia mengambil P, Tio hanya bisa mengambil Q dan Hadi mendapat R. Jika Nia mengambil R, Hadi terpaksa mengambil Q sehingga Tio mendapat P.
Kedua kemungkinan sah dan tidak ada pilihan ketiga bagi Nia. Perubahan tugas satu orang memaksa kedua rekannya ikut bertukar tugas.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Analitis'
  AND source IS '2024'
  AND prompt IS 'Tiga pemeriksa harus menyelesaikan tugas P, Q, R. Nia hanya bisa P atau R. Hadi hanya bisa R. Tio hanya bisa Q atau P. Jika tugas berbeda, apa tugas Nia?'
  AND json(options) IS '["P atau R","R","P atau Q","Q","P"]'
  AND json(weights) IS '[0,0,0,0,5]'
  AND explanation IS 'Mulailah dari orang yang pilihannya paling sedikit. Setelah Hadi mendapat R, coret R dari semua daftar lain. Nia semula hanya memiliki P dan R sehingga tinggal P. Tio masih bisa mengambil Q dan setiap orang mendapat tugas berbeda.'
  AND reference_url IS 'https://jdih.menpan.go.id/dokumen-hukum/keputusan-menteri-pendayagunaan-aparatur-negara-dan-reformasi-birokrasi-nomor-321-tahun-2024-tentang-1851'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Tiga pemeriksa masing-masing harus menerima satu tugas berbeda. Nia bisa mengerjakan P atau R, Hadi bisa Q atau R, dan Tio bisa P atau Q. Berapa pembagian tugas yang mungkin dan bagaimana perubahan tugas Tio jika Nia beralih dari P ke R?' COLLATE NOCASE);

UPDATE questions
SET topic = 'Teknologi informasi',
    prompt = 'Mesin cetak layanan mengeluarkan nomor antrean baru setiap kali tombol ditekan. Pengunjung kerap menekan dua kali karena layar diam selama delapan detik. Anda dapat mengajukan perubahan antarmuka. Perbaikan mana yang paling membantu?',
    options = '["Sediakan petugas untuk mengambil tiket kedua yang tercetak di jam sibuk.","Tampilkan hitung mundur setelah sentuhan pertama dan arahkan pengguna ke petugas jika tiket belum keluar.","Pasang stiker berisi waktu tunggu di dekat layar dan tunjukkan cara menekan tombol.","Tampilkan status permintaan segera, cegah pengiriman ganda selama diproses, dan sediakan cara mencoba ulang bila gagal.","Abaikan semua sentuhan tambahan selama satu menit tanpa memberikan keterangan pada layar."]',
    weights = '[2,4,3,5,1]',
    explanation = 'Pengunjung tidak tahu apakah mesin sudah menerima perintah. Mereka mencoba lagi, lalu memperoleh nomor tambahan. Umpan balik langsung menjawab keraguan, pembatasan saat proses berlangsung mencegah duplikasi, dan jalur coba ulang menangani kegagalan nyata.
Hitung mundur membantu tetapi masih memungkinkan pengiriman ganda. Stiker dan bantuan petugas bergantung pada perhatian orang. Memblokir masukan tanpa penjelasan memperpanjang ketidakpastian.',
    reference_url = 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=18'
WHERE active = 1 AND category IS 'TKP'
  AND topic IS 'Pelayanan publik'
  AND source IS '2026'
  AND prompt IS 'Warga berulang kali gagal mencetak dokumen karena instruksi tersembunyi pada langkah terakhir. Apa tindakan Anda?'
  AND json(options) IS '["Salahkan gawai pengguna tanpa memeriksa langkah","Pandu pengguna saat meminta bantuan","Perbaiki urutan instruksi, uji panduan dengan pengguna, dan bantu pemohon yang sedang menunggu","Buat panduan bergambar untuk pencetakan","Minta setiap pengguna mencoba dari awal tanpa penjelasan"]'
  AND json(weights) IS '[1,3,5,4,2]'
  AND explanation IS 'Perbaikan berbasis penggunaan menangani kegagalan sekarang dan mencegahnya berulang.
Gambar bisa membantu, tetapi urutan yang membingungkan tetap memicu kesalahan. Uji apakah pengguna baru dapat mencetak sendiri dengan mengikuti panduan yang diperbaiki.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TKP' AND prompt = 'Mesin cetak layanan mengeluarkan nomor antrean baru setiap kali tombol ditekan. Pengunjung kerap menekan dua kali karena layar diam selama delapan detik. Anda dapat mengajukan perubahan antarmuka. Perbaikan mana yang paling membantu?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Seusai pemberitaan konflik luar negeri, rekan Anda merencanakan acara solidaritas. Ia mengusulkan setiap peserta dari negara yang terlibat diminta membacakan penolakan terhadap kekerasan sebelum masuk. Anda turut menyusun tata acara. Apa usulan Anda?',
    options = '["Minta komunitas bersangkutan mengirim satu wakil untuk menyampaikan pendirian kelompoknya.","Hapus pembacaan khusus dan ganti dengan pengingat tertulis tentang perilaku selama kegiatan.","Terapkan tata tertib damai bagi semua orang dan buka sesi solidaritas secara sukarela tanpa mengelompokkan asal peserta.","Beri peserta dari negara terkait pilihan mengirim pernyataan secara pribadi kepada panitia.","Pertahankan pembacaan khusus agar peserta lain merasa mendapatkan jaminan keamanan."]',
    weights = '[3,4,5,2,1]',
    explanation = 'Tujuan acara adalah solidaritas. Menuntut seseorang membuktikan sikap berdasarkan asalnya membebankan kepadanya tanggung jawab atas tindakan pihak lain.
Aturan perilaku yang berlaku umum menjaga ketertiban. Sesi sukarela juga memberi ruang menyampaikan solidaritas. Pengingat tertulis menghapus tekanan tetapi kurang membuka kesempatan berpartisipasi. Perwakilan dan pernyataan privat masih menandai kelompok tertentu. Pembacaan wajib paling menekan.',
    reference_url = 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=18'
WHERE active = 1 AND category IS 'TKP'
  AND topic IS 'Anti radikalisme'
  AND source IS 'Tryout'
  AND prompt IS 'Berita tentang konflik luar negeri mengundang komentar yang menyasar tetangga dari asal tertentu. Apa tindakan Anda?'
  AND json(options) IS '["Ajak anggota membahas berita tanpa menyinggung individu","Hentikan komentar yang menargetkan, berikan informasi terverifikasi, dan dukung tetangga yang terdampak","Tutup seluruh pembicaraan berita sampai batas waktu tidak jelas","Laporkan komentar pada moderator untuk penanganan","Balas dengan seruan boikot terhadap kelompok lain"]'
  AND json(weights) IS '[3,5,2,4,1]'
  AND explanation IS 'Konflik luar negeri tidak boleh dijadikan alasan mendiskriminasi orang di sekitar.
Pelaporan memulai proses penanganan. Menghentikan serangan saat itu juga dan memberi informasi yang benar mengurangi dampak sambil menunggu moderator bertindak.'
  AND reference_url IS 'https://www.detik.com/edu/detikpedia/d-7581288/50-contoh-soal-skd-cpns-2024-lengkap-ada-twk-tiu-dan-tkp/amp'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TKP' AND prompt = 'Seusai pemberitaan konflik luar negeri, rekan Anda merencanakan acara solidaritas. Ia mengusulkan setiap peserta dari negara yang terlibat diminta membacakan penolakan terhadap kekerasan sebelum masuk. Anda turut menyusun tata acara. Apa usulan Anda?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Ayumi membeli 30 kotak seharga Rp360.000. Lima kotak rusak tanpa nilai jual. Sebanyak 15 kotak telah laku dengan harga Rp16.000 per kotak. Jika sisa kotak yang layak dijual habis dengan harga seragam, berapa harga minimum per kotak agar Ayumi tidak rugi?',
    options = '["Rp10.000","Rp16.000","Rp12.000","Rp15.000","Rp14.400"]',
    weights = '[0,0,5,0,0]',
    explanation = 'Titik impas tercapai ketika seluruh hasil penjualan sama dengan modal. Lima belas kotak menghasilkan 15 × Rp16.000 = Rp240.000. Kekurangan untuk menutup modal adalah Rp120.000.
Kotak layak yang belum terjual tinggal 30 − 5 − 15 = 10. Bagi kekurangan itu dengan 10 sehingga harganya Rp12.000 per kotak. Membagi modal awal dengan 25 mengabaikan penjualan yang sudah terjadi.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Soal cerita'
  AND source IS 'Tryout'
  AND prompt IS 'Ayumi membeli 30 kotak seharga Rp360.000. Sebanyak 5 rusak dan sisanya terjual dengan harga Rp16.000 per kotak. Berapa laba penjualannya dalam ribu rupiah?'
  AND json(options) IS '["30","35","50","45","40"]'
  AND json(weights) IS '[0,0,0,0,5]'
  AND explanation IS 'Ubah semua nilai uang ke ribuan rupiah. Dari 30 kotak, hanya 30 − 5 = 25 yang menghasilkan uang. Modal tetap 360 karena lima kotak rusak juga sudah dibeli. Laba adalah uang penjualan dikurangi seluruh modal tersebut.
Penerimaan 25 × 16 = 400 ribu. Setelah dikurangi biaya 360 ribu, laba 40 ribu.'
  AND reference_url IS 'https://tirto.id/contoh-soal-cat-bkn-skd-cpns-dan-jawabannya-gEU6'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Ayumi membeli 30 kotak seharga Rp360.000. Lima kotak rusak tanpa nilai jual. Sebanyak 15 kotak telah laku dengan harga Rp16.000 per kotak. Jika sisa kotak yang layak dijual habis dengan harga seragam, berapa harga minimum per kotak agar Ayumi tidak rugi?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Amati perubahan penanda sudut, arah panah, dan titik pada pasangan pertama. Kartu mana yang memenuhi ketiga pola sekaligus?'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Analogi figural'
  AND source IS 'Tryout'
  AND prompt IS 'Pasangan kiri menjadi contoh. Gambar apa yang melengkapi pasangan kanan?'
  AND json(options) IS '["Panah ke kanan atas, lingkaran kosong di kanan atas, 3 titik","Panah ke kanan bawah, lingkaran isi di kanan atas, 3 titik","Panah ke kanan atas, lingkaran isi di kanan bawah, 3 titik","Panah ke kanan atas, lingkaran isi di kanan atas, 4 titik","Panah ke kanan atas, lingkaran isi di kanan atas, 3 titik"]'
  AND json(weights) IS '[0,0,0,0,5]'
  AND explanation IS 'Pencerminan terhadap garis mendatar seperti bayangan di permukaan air. Posisi bawah berpindah ke atas sedangkan kanan tetap kanan. Sesudah menentukan tempat, cek warna lingkaran dan hitung satu titik tambahan. Panel yang hanya mencerminkan arah belum lengkap.
Cerminkan arah panah dan letak lingkaran terhadap sumbu mendatar. Isian lingkaran dibalik, dan jumlah titik bertambah satu. Itu menghasilkan pilihan E.'
  AND reference_url IS 'https://www.youtube.com/watch?v=0v78rtNZUzQ'
  AND image_path IS '/figural/skd400-12.png'
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Amati perubahan penanda sudut, arah panah, dan titik pada pasangan pertama. Kartu mana yang memenuhi ketiga pola sekaligus?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Lima kode loker berupa bilangan bulat berurutan dengan jumlah 165. Petugas mengalikan kode terkecil dengan kode terbesar sebagai angka kontrol. Berapa hasilnya?',
    options = '["1.089","1.085","1.088","1.155","1.024"]',
    weights = '[0,5,0,0,0]',
    explanation = 'Pada lima bilangan berurutan, angka di kiri dan kanan berjarak sama dari tengah. Karena itu kode tengah sama dengan rata-rata, yaitu 165 ÷ 5 = 33.
Dua langkah ke kiri menghasilkan 31 dan dua langkah ke kanan menghasilkan 35. Kalikan 31 × 35 = 1.085. Nilai 1.089 berasal dari mengalikan kode tengah dengan dirinya sendiri.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Berhitung'
  AND source IS '2026'
  AND prompt IS 'Kode tempat penyimpanan di sekolah laut Labuan menggunakan 5 bilangan bulat berurutan yang jumlahnya 165. Apa kode terbesar dalam kelompok itu?'
  AND json(options) IS '["35","38","33","31","34"]'
  AND json(weights) IS '[5,0,0,0,0]'
  AND explanation IS 'Pada lima bilangan berurutan, dua angka di kiri lebih kecil 1 dan 2 dari angka tengah. Dua angka di kanan lebih besar 1 dan 2. Selisih itu saling menutup, sehingga rata-ratanya tepat di tengah. Urutannya menjadi 31, 32, 33, 34, 35.
Untuk mengecek, jumlahkan 31 + 32 + 33 + 34 + 35 = 165. Jadi kode terbesar adalah 35.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Lima kode loker berupa bilangan bulat berurutan dengan jumlah 165. Petugas mengalikan kode terkecil dengan kode terbesar sebagai angka kontrol. Berapa hasilnya?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Pengumuman berbunyi “Hanya instruktur boleh meminjam alat pada hari Jumat.” Seorang penyunting ingin mengubah batasan pelaku menjadi batasan hari. Kalimat mana yang berarti instruktur boleh meminjam alat pada Jumat saja?',
    options = '["Instruktur boleh meminjam hanya alat praktik pada hari Jumat.","Hanya instruktur yang boleh meminjam alat pada hari Jumat.","Instruktur hanya boleh meminjam alat, bukan membelinya, pada hari Jumat.","Pada hari Jumat, hanya instruktur yang boleh meminjam alat.","Instruktur boleh meminjam alat hanya pada hari Jumat."]',
    weights = '[0,0,0,0,5]',
    explanation = 'Kata “hanya” membatasi unsur yang langsung mengikutinya. Jika batasan mengenai hari, letakkan “hanya” tepat sebelum keterangan waktu.
“Hanya instruktur” membatasi orang yang diizinkan. “Hanya alat praktik” membatasi jenis benda. Keduanya tidak melarang instruktur meminjam pada hari lain.',
    reference_url = 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=16'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Bahasa Indonesia'
  AND source IS '2026'
  AND prompt IS 'Pilih kalimat yang efektif untuk pengumuman kelas.'
  AND json(options) IS '["Untuk peserta yang telah membayar dapat mencetak kartu.","Bagi peserta yang telah membayar dapat mencetak kartu.","Peserta yang telah membayar dapat mencetak kartu.","Kepada peserta yang telah membayar dapat mencetak kartu.","Dengan peserta yang telah membayar dapat mencetak kartu."]'
  AND json(weights) IS '[0,0,5,0,0]'
  AND explanation IS 'Subjek “peserta yang telah membayar” tidak memerlukan kata depan di awal.
Coba baca inti kalimat tanpa “yang telah membayar”. Hasilnya “Peserta dapat mencetak kartu”. Subjeknya sudah jelas. Kembalikan bagian tadi untuk membatasi peserta mana yang dimaksud.'
  AND reference_url IS 'https://badanbahasa.kemendikdasmen.go.id/resource/doc/files/SK_EYD_Edisi_V_16082022.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Pengumuman berbunyi “Hanya instruktur boleh meminjam alat pada hari Jumat.” Seorang penyunting ingin mengubah batasan pelaku menjadi batasan hari. Kalimat mana yang berarti instruktur boleh meminjam alat pada Jumat saja?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Pada pameran ketatanegaraan, keterangan Pasal 10 menyebut kekuasaan tertinggi Presiden hanya atas Angkatan Darat dan Angkatan Laut. Koreksi minimum apa yang membuat cakupannya sesuai UUD 1945?',
    options = '["Tambahkan Angkatan Udara pada daftar tersebut","Ganti Angkatan Darat dengan kementerian pertahanan","Hapus rincian angkatan dan cantumkan seluruh aparat penegak hukum","Sertakan Angkatan Udara sekaligus Kepolisian Negara","Ganti Angkatan Laut dengan Kepolisian Negara"]',
    weights = '[5,0,0,0,0]',
    explanation = 'Identifikasi dua unsur yang sudah benar dalam teks pameran. Angkatan Darat dan Angkatan Laut memang tercakup. Satu unsur yang belum dicantumkan adalah Angkatan Udara.
Pasal 10 menyebut ketiga angkatan itu. Menambah kepolisian atau seluruh aparat penegak hukum sekaligus justru memperluas daftar di luar rumusannya.'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Empat konsensus'
  AND source IS '2026'
  AND prompt IS 'Siapa yang menjalankan kekuasaan tertinggi atas Angkatan Darat, Angkatan Laut, dan Angkatan Udara menurut Pasal 10?'
  AND json(options) IS '["Menteri Pertahanan","Presiden","Ketua DPR","Panglima TNI","Majelis Permusyawaratan Rakyat"]'
  AND json(weights) IS '[0,5,0,0,0]'
  AND explanation IS 'Pasal 10 menetapkan kedudukan Presiden untuk ketiga angkatan.
Garisbawahi bahwa soal mencakup tiga angkatan sekaligus. Panglima atau pimpinan satu angkatan dan pemegang kekuasaan tertinggi menurut UUD merupakan pertanyaan berbeda. Gunakan kedudukan yang disebut Pasal 10.'
  AND reference_url IS 'https://jdih.dpr.go.id/index/uu1945'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Pada pameran ketatanegaraan, keterangan Pasal 10 menyebut kekuasaan tertinggi Presiden hanya atas Angkatan Darat dan Angkatan Laut. Koreksi minimum apa yang membuat cakupannya sesuai UUD 1945?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Penjahit menyiapkan Bendera Negara setinggi 80 cm. Ia meletakkan bidang merah setinggi 30 cm di atas bidang putih setinggi 50 cm. Bagaimana membetulkannya tanpa mengubah tinggi total?',
    options = '["Tambah bidang merah 20 cm dengan mengurangi putih 20 cm","Geser batas warna 10 cm ke bawah dengan merah tetap di atas","Geser batas warna 10 cm ke atas dengan putih tetap di bawah","Buat putih setinggi 40 cm di atas merah setinggi 40 cm","Tukar letak dua bidang tanpa mengubah tingginya"]',
    explanation = 'Periksa posisi warna dan ukuran setiap bagian menurut Pasal 4 ayat (1) UU Nomor 24 Tahun 2009. Merah sudah di atas. Dua bidang yang sama tinggi masing-masing memerlukan 80 ÷ 2 = 40 cm.
Merah perlu bertambah 10 cm dan putih berkurang 10 cm. Batas warna harus turun. Memindahkan 20 cm hanya menukar besar kedua bidang.',
    reference_url = 'https://peraturan.go.id/id/uu-no-24-tahun-2009'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Empat konsensus'
  AND source IS '2026'
  AND prompt IS 'Menurut UU Nomor 24 Tahun 2009, bagaimana susunan dan ukuran relatif bagian merah dan putih pada Bendera Negara?'
  AND json(options) IS '["Putih dua kali lebar merah dan berada di atas","Kedua bagian berukuran sama; merah di atas dan putih di bawah","Merah berada di samping kiri putih dengan lebar berbeda","Putih berada di atas merah dengan ukuran sama","Merah dua kali lebar putih dan berada di atas"]'
  AND json(weights) IS '[0,5,0,0,0]'
  AND explanation IS 'Pasal 4 ayat (1) UU Nomor 24 Tahun 2009 menempatkan merah di atas putih dan menyatakan kedua bagiannya berukuran sama.
Uji pilihan dengan dua syarat. Warna merah menempati bagian atas dan putih bagian bawah. Jika tinggi seluruh bendera 100 cm, setiap warna mendapat tinggi 50 cm.'
  AND reference_url IS 'https://peraturan.bpk.go.id/Download/27970/UU%20Nomor%2024%20Tahun%202009.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Penjahit menyiapkan Bendera Negara setinggi 80 cm. Ia meletakkan bidang merah setinggi 30 cm di atas bidang putih setinggi 50 cm. Bagaimana membetulkannya tanpa mengubah tinggi total?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Audit awal menemukan 12% dari 500 entri salah. Petugas membetulkan 30 kesalahan. Pemeriksaan berikutnya mengambil sampel acak hanya dari 60 entri yang semula salah. Berapa persentase entri yang masih salah dalam kelompok yang menjadi sumber sampel?',
    options = '["60% dari kelompok awal yang salah","50% dari kelompok awal yang salah","30% dari kelompok awal yang salah","12% dari kelompok awal yang salah","6% dari kelompok awal yang salah"]',
    explanation = 'Tentukan kelompok yang menjadi dasar persentase. Mula-mula 12/100 × 500 = 60 entri salah. Setelah perbaikan, tersisa 30 entri salah di kelompok yang sama.
Pertanyaan membatasi pengamatan pada 60 entri awal, jadi gunakan 30 ÷ 60 × 100% = 50%. Hasil 6% memakai seluruh 500 entri sebagai penyebut.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Berhitung'
  AND source IS '2026'
  AND prompt IS 'Dari 500 entri stasiun Cibatu, 12% semula ditandai salah. Petugas telah memperbaiki 30 entri salah. Berapa entri yang masih perlu diperbaiki?'
  AND json(options) IS '["440","30","33","29","60"]'
  AND json(weights) IS '[0,5,0,0,0]'
  AND explanation IS 'Pertanyaan meminta banyaknya kesalahan yang tersisa. Cari jumlah kesalahan semula dengan mengubah 12% menjadi 12/100. Ada lima kelompok berisi 100 entri dalam 500, jadi mula-mula ada 5 × 12 kesalahan. Perbaikan 30 entri mengurangi jumlah tersebut sebanyak 30.
Jumlah awal 500 × 12% = 60. Setelah 30 diperbaiki, jumlah tersisa 30.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Audit awal menemukan 12% dari 500 entri salah. Petugas membetulkan 30 kesalahan. Pemeriksaan berikutnya mengambil sampel acak hanya dari 60 entri yang semula salah. Berapa persentase entri yang masih salah dalam kelompok yang menjadi sumber sampel?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Staf menyusun daftar keputusan yang memerlukan pertimbangan Mahkamah Agung menurut Pasal 14 UUD 1945. Pasangan manakah yang seharusnya ia tempatkan dalam kelompok itu?',
    options = '["Amnesti dan abolisi","Abolisi dan rehabilitasi","Amnesti dan grasi","Rehabilitasi dan amnesti","Grasi dan rehabilitasi"]',
    explanation = 'Pertanyaan meminta dua tindakan yang memakai sumber pertimbangan yang sama. Pasal 14 ayat (1) mengelompokkan grasi dengan rehabilitasi. Presiden memperhatikan pertimbangan Mahkamah Agung untuk keduanya.
Ayat (2) memasangkan amnesti dengan abolisi dan melibatkan DPR. Satu istilah yang benar saja belum cukup jika pasangannya berasal dari ayat lain.'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Empat konsensus'
  AND source IS '2026'
  AND prompt IS 'Menurut UUD, untuk memberikan grasi Presiden memperhatikan pertimbangan lembaga mana?'
  AND json(options) IS '["Badan Pemeriksa Keuangan","Komisi Yudisial","Dewan Perwakilan Daerah","Dewan Perwakilan Rakyat","Mahkamah Agung"]'
  AND json(weights) IS '[0,0,0,0,5]'
  AND explanation IS 'Pasal 14 ayat 1 menetapkan peran pertimbangan Mahkamah Agung pada grasi dan rehabilitasi.
Kelompokkan kewenangan menurut jenis keputusan. Grasi dan rehabilitasi dikaitkan dengan pertimbangan MA. Amnesti dan abolisi dikaitkan dengan DPR. Fokus pada kata “grasi” untuk menentukan kelompok.'
  AND reference_url IS 'https://jdih.dpr.go.id/index/uu1945'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Staf menyusun daftar keputusan yang memerlukan pertimbangan Mahkamah Agung menurut Pasal 14 UUD 1945. Pasangan manakah yang seharusnya ia tempatkan dalam kelompok itu?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Dalam bagan pembentukan BPK, pemilihan anggota dan pemilihan pimpinan digambar sebagai satu pemungutan suara di DPR. Apa kesalahan utama bagan ini menurut Pasal 23F UUD 1945?',
    options = '["Pimpinan dipilih oleh sesama anggota BPK dari kalangan mereka sendiri","Pimpinan ditetapkan langsung oleh Presiden bersama peresmian anggota","Anggota dan pimpinan harus dipilih bersama oleh DPR dan DPD","Pimpinan dipilih melalui pemungutan suara dalam sidang MPR","Pemilihan anggota dilakukan DPD setelah mendapat masukan DPR"]',
    explanation = 'Pisahkan pertanyaan tentang masuk menjadi anggota dari pertanyaan tentang memimpin lembaga. Pada tahap pertama DPR memilih anggota dengan memperhatikan pertimbangan DPD, lalu Presiden meresmikannya.
Tahap kedua berlangsung di dalam BPK. Anggotanya sendiri menjadi pemilih sekaligus pihak yang dapat dipilih sebagai pimpinan. Karena itu kedua tahap tidak dapat digabung menjadi satu pemungutan suara di DPR.'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Empat konsensus'
  AND source IS '2026'
  AND prompt IS 'Ketika memilih anggota BPK, DPR memperhatikan pertimbangan lembaga apa?'
  AND json(options) IS '["DPD","Majelis Permusyawaratan Rakyat","KPU","Komisi Yudisial","Mahkamah Agung"]'
  AND json(weights) IS '[5,0,0,0,0]'
  AND explanation IS 'Pasal 23F ayat 1 menetapkan pertimbangan DPD dan peresmian oleh Presiden.
Pisahkan tiga kata kerja. DPR memilih, DPD memberi pertimbangan, dan Presiden meresmikan. Karena yang diminta pemberi pertimbangan, pilih lembaga pada tahap kedua itu.'
  AND reference_url IS 'https://jdih.dpr.go.id/index/uu1945'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Dalam bagan pembentukan BPK, pemilihan anggota dan pemilihan pimpinan digambar sebagai satu pemungutan suara di DPR. Apa kesalahan utama bagan ini menurut Pasal 23F UUD 1945?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Sebutan “sumbangan” dipakai untuk pembayaran wajib demi keperluan negara. Panitia berpendapat Pasal 23A UUD 1945 hanya berlaku jika namanya pajak. Bagaimana menilai alasan tersebut?',
    options = '["Pungutan di luar pajak cukup memperoleh persetujuan pembayar terbanyak","Sifat memaksa dan tujuan pungutan membuat dasar undang-undangnya perlu diperiksa","Besarnya pungutan menentukan apakah dasar hukum dibutuhkan","Istilah sumbangan otomatis membuat pembayarannya sukarela","Pasal tersebut berlaku hanya jika pungutan dihitung dari pendapatan"]',
    weights = '[0,5,0,0,0]',
    explanation = 'Lihat dua petunjuk pada kasus, yaitu kewajiban membayar dan penggunaan untuk keperluan negara. Pasal 23A menjangkau pajak serta pungutan lain yang bersifat memaksa untuk keperluan negara.
Mengubah judul pembayaran tidak mengubah sifatnya. Karena itu perlu diperiksa pengaturannya dalam undang-undang. Besaran atau persetujuan mayoritas bukan ukuran yang disebut pasal tersebut.'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Empat konsensus'
  AND source IS '2026'
  AND prompt IS 'Mahasiswa memeriksa pembebanan pungutan negara yang bersifat memaksa. Berdasarkan Pasal 23A, dasar pengaturannya harus berupa …'
  AND json(options) IS '["Undang-undang","Keputusan rapat warga","Pernyataan kepala unit","Surat edaran pejabat","Kesepakatan pelaksana internal"]'
  AND json(weights) IS '[5,0,0,0,0]'
  AND explanation IS 'Pajak dan pungutan lain yang bersifat memaksa untuk keperluan negara diatur dengan undang-undang.
Temukan ciri pungutan yang ditanyakan, yaitu bersifat memaksa dan untuk keperluan negara. Fokus pada bentuk aturan yang menjadi dasar pungutan, bukan pada instansi yang menarik pembayaran.'
  AND reference_url IS 'https://jdih.dpr.go.id/index/uu1945'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Sebutan “sumbangan” dipakai untuk pembayaran wajib demi keperluan negara. Panitia berpendapat Pasal 23A UUD 1945 hanya berlaku jika namanya pajak. Bagaimana menilai alasan tersebut?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Label arsip memerlukan bentuk non- yang diikuti nama berhuruf awal kapital. Bagaimana petugas menuliskannya di dalam kalimat?'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Bahasa Indonesia'
  AND source IS '2026'
  AND prompt IS 'Manakah kalimat dalam naskah Label Status yang memperlakukan bentuk terikat menurut EYD?'
  AND json(options) IS '["Berkas non--Indonesia memerlukan terjemahan.","Berkas non -Indonesia memerlukan terjemahan.","Berkas non-Indonesia memerlukan terjemahan.","Berkas non Indonesia memerlukan terjemahan.","Berkas nonIndonesia memerlukan terjemahan."]'
  AND json(weights) IS '[0,0,5,0,0]'
  AND explanation IS 'Bentuk terikat yang diikuti kata berhuruf awal kapital dihubungkan dengan tanda hubung.
Pada kata “non-Indonesia”, bagian kedua tetap memakai huruf kapital karena merupakan nama diri. Pertahankan huruf I dan letakkan tanda hubung sebelum nama tersebut. Bandingkan dengan bentuk seperti “nonaktif” yang tidak memuat nama diri.'
  AND reference_url IS 'https://badanbahasa.kemendikdasmen.go.id/resource/doc/files/SK_EYD_Edisi_V_16082022.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Label arsip memerlukan bentuk non- yang diikuti nama berhuruf awal kapital. Bagaimana petugas menuliskannya di dalam kalimat?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Sebuah pameran memiliki lima ruang berurutan. Ruang kedua berisi lukisan. Keramik harus tampil sebelum tekstil, sedangkan ruang patung tepat setelah ruang ukiran. Setiap koleksi menempati satu ruang. Di nomor berapa saja tekstil mungkin dipamerkan?',
    explanation = 'Ukiran dan patung memerlukan dua tempat berdampingan dalam urutan itu. Karena tempat kedua sudah diisi lukisan, keduanya hanya bisa di ruang 3–4 atau 4–5.
Jika pasangan di 3–4, keramik dan tekstil mengisi 1 dan 5. Jika pasangan di 4–5, keduanya mengisi 1 dan 3. Keramik selalu lebih dahulu, sehingga tekstil hanya bisa di ruang 3 atau 5.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Analitis'
  AND source IS '2026'
  AND prompt IS 'Pada susunan kerja audit gudang, boks peta di posisi 2; peti kabel sebelum map foto; laci kertas langsung sesudah paket buku. Apa himpunan semua posisi yang mungkin untuk map foto?'
  AND json(options) IS '["posisi 2 atau 3","posisi 2 atau 5","posisi 3 atau 4","posisi 2, 3, 4, atau 5","posisi 3 atau 5"]'
  AND json(weights) IS '[0,0,0,0,5]'
  AND explanation IS 'Boks peta mengisi tempat kedua. Paket buku dan laci kertas harus berdampingan, sehingga hanya bisa di 3–4 atau 4–5. Jika di 3–4, peti dan map mengisi 1 dan 5. Jika di 4–5, keduanya mengisi 1 dan 3. Peti harus lebih dahulu, sehingga map selalu mendapat tempat yang lebih akhir.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Sebuah pameran memiliki lima ruang berurutan. Ruang kedua berisi lukisan. Keramik harus tampil sebelum tekstil, sedangkan ruang patung tepat setelah ruang ukiran. Setiap koleksi menempati satu ruang. Di nomor berapa saja tekstil mungkin dipamerkan?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Ada kegentingan yang memaksa. Seorang penulis menyatakan bahwa Perppu baru dapat ditetapkan setelah persetujuan awal DPR. Bagian mana yang perlu diluruskan berdasarkan Pasal 22 UUD 1945?',
    options = '["DPR menetapkan Perppu terlebih dahulu, Presiden meresmikannya pada masa sidang berikut","Persetujuan awal DPD menggantikan persetujuan awal DPR","Presiden menetapkannya setelah memperoleh putusan pendahuluan MK","Presiden menetapkannya lebih dahulu, persetujuan DPR diminta dalam persidangan berikut","DPR memberikan persetujuan sebelum penetapan dan menilai lagi setelah satu tahun"]',
    weights = '[0,0,0,5,0]',
    explanation = 'Perppu adalah peraturan pemerintah pengganti undang-undang. Kuncinya terletak pada urutan. Dalam kegentingan yang memaksa, Pasal 22 ayat (1) memberi Presiden kewenangan menetapkannya.
Ayat (2) mengatur persetujuan DPR pada persidangan berikut. Persetujuan itu tetap perlu, tetapi memindahkannya ke tahap sebelum penetapan mengubah mekanisme yang diuji.'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Empat konsensus'
  AND source IS '2026'
  AND prompt IS 'Dalam hal kegentingan yang memaksa, peraturan pemerintah pengganti undang-undang ditetapkan oleh siapa?'
  AND json(options) IS '["Presiden","Menteri yang membidangi persoalannya","Mahkamah Agung","Majelis Permusyawaratan Rakyat","Dewan Perwakilan Rakyat"]'
  AND json(weights) IS '[5,0,0,0,0]'
  AND explanation IS 'Pasal 22 ayat 1 memberi kewenangan penetapan Perppu kepada Presiden.
Kenali dahulu tahap prosesnya. Soal menyebut keadaan mendesak dan meminta siapa yang menetapkan Perppu. Tugas DPR untuk menilai persetujuan terjadi pada tahap yang berbeda.'
  AND reference_url IS 'https://jdih.dpr.go.id/index/uu1945'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Ada kegentingan yang memaksa. Seorang penulis menyatakan bahwa Perppu baru dapat ditetapkan setelah persetujuan awal DPR. Bagian mana yang perlu diluruskan berdasarkan Pasal 22 UUD 1945?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Penyunting ingin menyandingkan dua kelompok pegawai dalam satu kalimat dengan pasangan penghubung yang baku. Rumusan mana yang dapat dimuat dalam notula?'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Bahasa Indonesia'
  AND source IS '2026'
  AND prompt IS 'Pilih kalimat yang efektif untuk notulensi rapat.'
  AND json(options) IS '["Kelengkapan itu diperlukan baik untuk pegawai tetap tetapi untuk tenaga kontrak.","Kelengkapan itu diperlukan baik untuk pegawai tetap maupun untuk tenaga kontrak.","Kelengkapan itu diperlukan baik untuk pegawai tetap atau untuk tenaga kontrak.","Kelengkapan itu diperlukan baik pegawai tetap lalu tenaga kontrak.","Kelengkapan itu diperlukan untuk baik pegawai tetap melainkan tenaga kontrak."]'
  AND json(weights) IS '[0,5,0,0,0]'
  AND explanation IS 'Kata penghubung korelatif baik berpasangan dengan maupun.
Coba hilangkan keterangan panjangnya sehingga tersisa pola “baik untuk A maupun untuk B”. Kedua bagian memakai “untuk” dan berkedudukan sama. Bentuk sejajar ini memudahkan pemeriksaan pasangan kata.'
  AND reference_url IS 'https://ejaan.kemendikdasmen.go.id/'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Penyunting ingin menyandingkan dua kelompok pegawai dalam satu kalimat dengan pasangan penghubung yang baku. Rumusan mana yang dapat dimuat dalam notula?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Dalam simulasi, anggota MPR berjumlah 720 orang. Sebanyak 479 hadir pada sidang perubahan pasal UUD. Semua yang hadir mendukung usulnya. Apa yang harus diperhatikan sebelum pemungutan suara?',
    options = '["Masih diperlukan 61 anggota untuk memenuhi kuorum tiga perempat","Dukungan seluruh peserta menghapus persyaratan kuorum","Kehadiran cukup sebab seluruh peserta sidang sepakat","Kehadiran sudah cukup karena melampaui separuh anggota","Kehadiran kurang satu anggota dari kuorum sidang perubahan"]',
    explanation = 'Kuorum adalah jumlah minimum anggota yang harus hadir. Pasal 37 ayat (3) mensyaratkan setidaknya dua pertiga dari seluruh anggota untuk sidang perubahan. Dua pertiga dari 720 adalah 480.
Kehadiran 479 masih kurang satu. Kesepakatan orang yang hadir tidak menggantikan syarat untuk mengadakan sidang.'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Empat konsensus'
  AND source IS '2026'
  AND prompt IS 'Usul perubahan naskah UUD telah dijadwalkan. Ambang kehadiran untuk sidang perubahan menurut Pasal 37 ayat 3 ialah …'
  AND json(options) IS '["Tepat setengah dari anggota MPR","Dua pertiga dari anggota DPR saja","Sepertiga dari anggota yang hadir di gedung","Seluruh anggota DPD tanpa DPR","Sekurang-kurangnya dua pertiga dari jumlah anggota MPR"]'
  AND json(weights) IS '[0,0,0,0,5]'
  AND explanation IS 'Kuorum sidang perubahan dihitung dari jumlah anggota MPR.
Kuorum adalah jumlah minimum orang yang harus hadir agar sidang dapat berlangsung. Misalkan ada 600 anggota. Dua pertiga berarti 600 ÷ 3 × 2 = 400 orang hadir. Ini berbeda dari banyaknya suara setuju untuk mengambil putusan.'
  AND reference_url IS 'https://jdih.dpr.go.id/index/uu1945'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Dalam simulasi, anggota MPR berjumlah 720 orang. Sebanyak 479 hadir pada sidang perubahan pasal UUD. Semua yang hadir mendukung usulnya. Apa yang harus diperhatikan sebelum pemungutan suara?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Tiga kartu alur pengangkatan hakim agung bertuliskan “persetujuan”, “penetapan”, dan “pengusulan”. Urutan pelaku mana yang benar jika dibaca sejak pengusulan hingga penetapan menurut UUD 1945?',
    options = '["DPR → Komisi Yudisial → Mahkamah Agung","Komisi Yudisial → DPR → Presiden","Mahkamah Agung → DPR → Presiden","Presiden → DPR → Komisi Yudisial","Komisi Yudisial → Presiden → DPR"]',
    weights = '[0,5,0,0,0]',
    explanation = 'Mulailah dari tindakan paling awal, bukan dari urutan kartu yang diberikan. Komisi Yudisial mengusulkan calon. DPR berikutnya memberikan persetujuan. Presiden lalu menetapkan hakim agung sesuai Pasal 24A ayat (3).
Pilihan yang memuat ketiga lembaga yang tepat masih dapat salah bila persetujuan dan penetapan dipertukarkan.'
WHERE active = 1 AND category IS 'TWK'
  AND topic IS 'Empat konsensus'
  AND source IS '2026'
  AND prompt IS 'Menurut UUD, siapa menetapkan hakim agung setelah calon disetujui DPR?'
  AND json(options) IS '["Ketua Mahkamah Agung","Ketua Mahkamah Konstitusi","Presiden","Ketua DPR","Ketua Komisi Yudisial"]'
  AND json(weights) IS '[0,0,5,0,0]'
  AND explanation IS 'Pasal 24A ayat 3 membedakan pengusulan KY, persetujuan DPR, dan penetapan Presiden.
Urutkan tahapannya. Komisi Yudisial mengusulkan calon, DPR memberikan persetujuan, lalu Presiden menetapkan. Karena kata yang dipakai adalah “menetapkan”, cari pelaku pada tahap terakhir.'
  AND reference_url IS 'https://jdih.dpr.go.id/index/uu1945'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TWK' AND prompt = 'Tiga kartu alur pengangkatan hakim agung bertuliskan “persetujuan”, “penetapan”, dan “pengusulan”. Urutan pelaku mana yang benar jika dibaca sejak pengusulan hingga penetapan menurut UUD 1945?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Lantai 10 m × 8 m ditutup rapat dengan ubin persegi bersisi 50 cm tanpa pemotongan. Ubin yang menyentuh dinding dicat biru, termasuk di sudut. Berapa ubin biru yang diperlukan?',
    options = '["68 ubin","80 ubin","74 ubin","72 ubin","76 ubin"]',
    explanation = 'Setiap meter memuat dua ubin, sehingga tersusun 20 kolom dan 16 baris. Baris paling atas dan paling bawah memakai 2 × 20 = 40 ubin.
Dua tepi samping masing-masing menyisakan 16 − 2 = 14 ubin karena sudutnya telah dicat. Jumlahnya 40 + 2 × 14 = 68 ubin. Menjumlahkan empat sisi penuh menghasilkan 72 karena tiap sudut terhitung dua kali.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Soal cerita'
  AND source IS '2026'
  AND prompt IS 'Lantai ruang di posko Muncar berbentuk persegi panjang 10 m × 8 m. Berapa ubin persegi sisi 50 cm yang diperlukan bila tidak ada celah dan ubin tidak dipotong?'
  AND json(options) IS '["320","400","80","4.000","240"]'
  AND json(weights) IS '[5,0,0,0,0]'
  AND explanation IS 'Samakan satuan lebih dulu. Sisi 50 cm sama dengan setengah meter, jadi tiap meter muat 2 ubin. Sepanjang 10 meter ada 20 ubin dalam satu baris. Selebar 8 meter ada 16 baris. Kalikan 20 × 16 untuk menghitung semua ubin. Bisa juga memakai luas.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Lantai 10 m × 8 m ditutup rapat dengan ubin persegi bersisi 50 cm tanpa pemotongan. Ubin yang menyentuh dinding dicat biru, termasuk di sudut. Berapa ubin biru yang diperlukan?' COLLATE NOCASE);

UPDATE questions
SET prompt = 'Peta berskala 1 banding 4.000 diperbesar hingga setiap panjang pada kertas menjadi 160% dari semula. Label skalanya belum diganti. Skala berapa yang sesuai untuk hasil cetak baru?',
    options = '["1 banding 2.500","1 banding 2.400","1 banding 4.000","1 banding 1.600","1 banding 6.400"]',
    weights = '[5,0,0,0,0]',
    explanation = 'Pilih satu ruas yang semula tergambar sepanjang 1 cm. Panjang sebenarnya 4.000 cm. Setelah diperbesar, ruas yang sama menjadi 1,6 cm sedangkan panjang sebenarnya tetap.
Bagi kedua nilai dengan 1,6. Kini 1 cm mewakili 2.500 cm. Mengalikan 4.000 dengan 1,6 akan membuat gambar justru lebih kecil.'
WHERE active = 1 AND category IS 'TIU'
  AND topic IS 'Soal cerita'
  AND source IS '2026'
  AND prompt IS 'Pada peta fasilitas gudang Ambarawa, panjang lintasan adalah 8 cm pada skala 1:4000. Berapa panjang sebenarnya dalam meter?'
  AND json(options) IS '["280","32.000","360","320","32"]'
  AND json(weights) IS '[0,0,0,5,0]'
  AND explanation IS 'Skala 1 banding 4.000 berarti satu satuan pada peta sama dengan 4.000 satuan yang sama di lapangan. Kalikan 8 cm dengan 4.000 menjadi 32.000 cm. Karena setiap 100 cm sama dengan satu meter, bagi 32.000 dengan 100.
Panjang sebenarnya adalah 32.000 ÷ 100 = 320 meter.'
  AND reference_url IS 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  AND image_path IS NULL
  AND NOT EXISTS (SELECT 1 FROM questions WHERE category = 'TIU' AND prompt = 'Peta berskala 1 banding 4.000 diperbesar hingga setiap panjang pada kertas menjadi 160% dari semula. Label skalanya belum diganti. Skala berapa yang sesuai untuk hasil cetak baru?' COLLATE NOCASE);

-- Hindari impor ulang naskah lama dari salinan paket sebelum kurasi.
INSERT OR IGNORE INTO retired_questions(category,is_image,content) VALUES
  ('TIU',0,'Dalam sebuah skema ongkos, satu kupon mencakup 4 perjalanan dan tidak dapat dibeli satuan. Nara perlu 19 perjalanan. Berapa perjalanan akan tersisa dari kupon minimum yang perlu dibelinya?'),
  ('TIU',0,'P adalah 18% dari 250. Q adalah 45% dari 100. Pernyataan mana yang benar?'),
  ('TIU',0,'Deret dua aturan bergantian: 2, 5, 6, 10, 12, 20, 20, 40, …. Dua bilangan berikutnya adalah …'),
  ('TIU',0,'Kurir dapat melewati jalur dua arah berikut dengan waktu tempuh dalam menit. A–B (6), A–C (3), C–B (2), B–D (4), C–D (9), D–E (3), dan B–E (8). Tanpa waktu singgah, berapa menit tercepat dari A ke E?'),
  ('TIU',0,'Tanpa menuliskan seluruh hasil perkalian 1 × 2 × 3 × … × 80, tentukan banyak angka nol berturut-turut di ujung kanan hasilnya.'),
  ('TWK',0,'Aturan layanan daerah bertentangan dengan undang-undang yang menjadi rujukannya. Lembaga yang berwenang menguji peraturan di bawah undang-undang terhadap undang-undang adalah …'),
  ('TWK',0,'Siapa yang berwenang menguji undang-undang terhadap Undang-Undang Dasar sesuai Pasal 24C ayat 1?'),
  ('TWK',0,'Kata penghubung mana yang paling tepat? “Jadwal semula sudah diumumkan. …, jadwal itu berubah setelah aula tidak dapat digunakan.”'),
  ('TWK',0,'Siapkan penulisan kebangsaan yang sesuai huruf kapital.'),
  ('TIU',0,'Jika angkutan dipindah, semua penumpang terdaftar dikirimi notifikasi. Sebagian yang terdaftar mengonfirmasi tidak dikirimi notifikasi. Apa simpulannya dari premis itu?'),
  ('TIU',0,'Tiga pemeriksa harus menyelesaikan tugas P, Q, R. Nia hanya bisa P atau R. Hadi hanya bisa R. Tio hanya bisa Q atau P. Jika tugas berbeda, apa tugas Nia?'),
  ('TKP',0,'Warga berulang kali gagal mencetak dokumen karena instruksi tersembunyi pada langkah terakhir. Apa tindakan Anda?'),
  ('TKP',0,'Berita tentang konflik luar negeri mengundang komentar yang menyasar tetangga dari asal tertentu. Apa tindakan Anda?'),
  ('TIU',0,'Ayumi membeli 30 kotak seharga Rp360.000. Sebanyak 5 rusak dan sisanya terjual dengan harga Rp16.000 per kotak. Berapa laba penjualannya dalam ribu rupiah?'),
  ('TIU',0,'Kode tempat penyimpanan di sekolah laut Labuan menggunakan 5 bilangan bulat berurutan yang jumlahnya 165. Apa kode terbesar dalam kelompok itu?'),
  ('TWK',0,'Pilih kalimat yang efektif untuk pengumuman kelas.'),
  ('TWK',0,'Siapa yang menjalankan kekuasaan tertinggi atas Angkatan Darat, Angkatan Laut, dan Angkatan Udara menurut Pasal 10?'),
  ('TWK',0,'Menurut UU Nomor 24 Tahun 2009, bagaimana susunan dan ukuran relatif bagian merah dan putih pada Bendera Negara?'),
  ('TIU',0,'Dari 500 entri stasiun Cibatu, 12% semula ditandai salah. Petugas telah memperbaiki 30 entri salah. Berapa entri yang masih perlu diperbaiki?'),
  ('TWK',0,'Menurut UUD, untuk memberikan grasi Presiden memperhatikan pertimbangan lembaga mana?'),
  ('TWK',0,'Ketika memilih anggota BPK, DPR memperhatikan pertimbangan lembaga apa?'),
  ('TWK',0,'Mahasiswa memeriksa pembebanan pungutan negara yang bersifat memaksa. Berdasarkan Pasal 23A, dasar pengaturannya harus berupa …'),
  ('TWK',0,'Manakah kalimat dalam naskah Label Status yang memperlakukan bentuk terikat menurut EYD?'),
  ('TIU',0,'Pada susunan kerja audit gudang, boks peta di posisi 2; peti kabel sebelum map foto; laci kertas langsung sesudah paket buku. Apa himpunan semua posisi yang mungkin untuk map foto?'),
  ('TWK',0,'Dalam hal kegentingan yang memaksa, peraturan pemerintah pengganti undang-undang ditetapkan oleh siapa?'),
  ('TWK',0,'Pilih kalimat yang efektif untuk notulensi rapat.'),
  ('TWK',0,'Usul perubahan naskah UUD telah dijadwalkan. Ambang kehadiran untuk sidang perubahan menurut Pasal 37 ayat 3 ialah …'),
  ('TWK',0,'Menurut UUD, siapa menetapkan hakim agung setelah calon disetujui DPR?'),
  ('TIU',0,'Lantai ruang di posko Muncar berbentuk persegi panjang 10 m × 8 m. Berapa ubin persegi sisi 50 cm yang diperlukan bila tidak ada celah dan ubin tidak dipotong?'),
  ('TIU',0,'Pada peta fasilitas gudang Ambarawa, panjang lintasan adalah 8 cm pada skala 1:4000. Berapa panjang sebenarnya dalam meter?');

-- TIU · 18 soal latihan orisinal

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-01',
    'TIU',
    'Silogisme',
    '2026',
    'Pentas diadakan di aula jika dan hanya jika hujan turun. Bila pentas di aula, tepat satu dari dua grup, Gita dan Laras, tampil. Malam ini Gita dan Laras keduanya tampil. Kesimpulan apa yang wajib benar?',
    '["Pentas pasti di luar aula, tetapi cuaca tidak dapat diketahui.","Cuaca pasti cerah sepanjang hari sehingga dua grup tampil.","Hujan turun tetapi pentas tetap di luar aula.","Malam ini tidak hujan dan pentas berlangsung di luar aula.","Malam ini tidak hujan dan pentas berlangsung di aula."]',
    '[0,0,0,5,0]',
    '“Tepat satu” menolak keadaan dua grup tampil sekaligus. Karena keduanya tampil, tempatnya pasti di luar aula.
Frasa “jika dan hanya jika” mengikat dua arah. Andaikan hujan turun malam ini, pentas wajib di aula. Karena faktanya di luar, malam ini tidak hujan. Kita tidak tahu cuaca sepanjang hari ataupun penyebab kedua grup tampil.',
    'https://openstax.org/books/contemporary-mathematics/pages/2-4-truth-tables-for-the-conditional-and-biconditional',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-02',
    'TIU',
    'Silogisme',
    '2026',
    'Hari ini tepat empat bab diperiksa oleh tiga editor. Setiap bab ditangani tepat satu dari ketiga editor itu. Masing-masing editor memeriksa setidaknya satu bab hari ini. Apa yang pasti benar?',
    '["Ketiga editor memeriksa jumlah bab yang sama.","Sedikitnya satu editor memeriksa tiga bab hari ini.","Tepat satu editor memeriksa dua bab dan dua editor lain masing-masing satu bab.","Editor pertama yang mulai bekerja memeriksa dua bab.","Satu bab diperiksa bersama agar semua editor mendapat tugas."]',
    '[0,0,5,0,0]',
    'Beri setiap editor satu bab dahulu karena itu syarat minimum. Larangan berbagi bab membuat tiga jatah awal ini memakai tiga bab yang berbeda.
Tinggal satu bab untuk dibagikan. Siapa pun penerimanya, pembagiannya selalu 2, 1, 1. Untuk memberi seseorang tiga bab, dua editor lainnya memerlukan sedikitnya dua bab lagi. Soal juga tidak menyatakan siapa yang mulai lebih dahulu.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=16',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-03',
    'TIU',
    'Penalaran induktif',
    '2026',
    'Kebun percobaan mencatat bibit yang berkecambah. Hasil pada suhu 18, 22, 26, 30, dan 34 °C berturut-turut 42%, 65%, 81%, 73%, dan 48%. Dalam tiga ulangan, urutan hasilnya sama. Untuk memperkirakan suhu terbaik hingga satuan derajat di antara 18 dan 34 °C, percobaan lanjutan mana yang paling informatif?',
    '["Perbanyak pengamatan di 18 dan 34 °C untuk menghitung rata-rata kedua ujung.","Uji suhu antara 22 dan 30 °C dengan jarak 1 °C sambil mempertahankan kondisi lainnya.","Bandingkan 25 dan 27 °C dengan memakai jenis bibit berbeda pada tiap suhu.","Tetapkan 26 °C sebagai nilai terbaik persis karena menang dalam semua ulangan.","Gunakan suhu di atas 34 °C karena kenaikan suhu semula menaikkan perkecambahan."]',
    '[0,5,0,0,0]',
    'Data naik sampai 26 °C lalu turun. Jadi daerah di sekitar 26 °C layak diteliti lebih rapat. Angka tertinggi di antara lima suhu belum memberi tahu hasil pada 25 atau 27 °C.
Jarak pengukuran lebih kecil membantu memperkirakan puncak. Pertahankan jenis bibit dan kondisi lain supaya perubahan hasil dapat ditafsirkan. Mengulang hanya suhu ujung tidak mengisi celah itu.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=16',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-04',
    'TIU',
    'Penalaran induktif',
    '2026',
    'Selama tiga pekan, penjualan jas hujan di kios terminal naik tajam sehari sebelum banyak bus terlambat. Pedagang memprediksi keterlambatan dari penjualan. Ketika kios memberi diskon besar pada pekan kering, penjualan melonjak tetapi bus tepat waktu. Tafsiran mana yang paling sesuai dengan kedua temuan?',
    '["Satu pekan berbeda cukup untuk meniadakan semua hubungan pada tiga pekan pertama.","Prakiraan hujan mungkin mendorong pembelian dan hujan kemudian menghambat perjalanan, sedangkan diskon dapat memicu pembelian sendiri.","Pembelian jas hujan membuat perjalanan bus melambat hanya jika harga penuh.","Diskon pasti mempercepat perjalanan bus sehingga menutup efek pembelian.","Urutan waktunya membuktikan penjualan adalah satu-satunya penyebab keterlambatan."]',
    '[0,5,0,0,0]',
    'Dua kejadian yang berurutan bisa mempunyai penyebab bersama. Misalnya, kabar hujan memicu belanja lebih awal dan hujan mengganggu bus keesokan hari.
Diskon memberi alasan membeli yang terpisah dari cuaca. Ini menjelaskan mengapa penjualan tinggi tidak selalu diikuti keterlambatan. Data mendukung kemungkinan tersebut, belum membuktikan penyebabnya.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=16',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-05',
    'TIU',
    'Analitis',
    '2026',
    'Dua pemain bergantian mengambil 1, 2, atau 3 kerang dari satu tumpukan. Pemenangnya orang yang mengambil kerang terakhir. Ada 18 kerang dan Anda mulai. Strategi mana yang menjamin kemenangan apa pun pilihan lawan?',
    '["Ambil 2, lalu samakan setiap pengambilan dengan lawan.","Ambil 3, lalu usahakan jumlah dua giliran selalu 4.","Ambil 2, lalu lengkapi setiap pengambilan lawan agar jumlah dua giliran menjadi 4.","Ambil 3, lalu tiru banyaknya kerang yang diambil lawan.","Ambil 1, lalu selalu ambil 3 bila tersedia."]',
    '[0,0,5,0,0]',
    'Bekerjalah mundur. Jika lawan menghadapi empat kerang, ia hanya bisa mengambil satu sampai tiga. Anda dapat mengambil sisanya. Hal yang sama berlaku bila Anda selalu menyisakan kelipatan empat.
Dari 18 ambil 2 sehingga tersisa 16. Balas 1 dengan 3, 2 dengan 2, atau 3 dengan 1. Setelah tiap balasan tersisa 12, 8, 4, lalu 0. Meniru tidak menjamin kemenangan. Misalnya, bila tersisa 4 dan lawan mengambil 1, meniru membuat sisa 2 yang bisa diambil lawan sekaligus.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=16',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-06',
    'TIU',
    'Analitis',
    '2026',
    'Petugas ingin memeriksa kelima mesin saat masing-masing sedang menyala. Mesin A menyala pukul 08.00–09.30, B 09.00–10.30, C 10.00–11.30, D 11.00–12.30, dan E 12.00–13.00. Satu kunjungan sesaat cukup untuk memeriksa semua mesin yang menyala saat itu. Pilih jadwal yang mencakup semuanya dengan kunjungan paling sedikit.',
    '["09.15 dan 11.15","09.15 dan 12.15","08.15, 10.45, dan 12.15","08.15, 09.45, 11.15, dan 12.15","09.15, 10.45, dan 12.15"]',
    '[0,0,0,0,5]',
    'Cari dulu batas minimumnya. Waktu nyala A, C, dan E terpisah. Satu kunjungan tidak bisa mengenai dua dari ketiganya. Jadi sedikitnya perlu tiga kunjungan.
Pukul 09.15 menjangkau A dan B. Pukul 10.45 menjangkau C. Pukul 12.15 menjangkau D dan E. Semua terperiksa tepat dengan tiga kunjungan. Jika kunjungan pertama dimajukan ke 08.15, mesin B akan terlewat.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=16',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-07',
    'TIU',
    'Berhitung',
    '2026',
    'Nilai suatu pecahan positif berubah menjadi 2/3 ketika pembilang dan penyebutnya masing-masing ditambah 2. Ketika pembilang dan penyebut semula masing-masing dikurangi 1, nilainya menjadi 1/2. Berapa selisih nilai pecahan semula terhadap 1/2?',
    '["1/14","1/10","1/12","1/28","1/7"]',
    '[5,0,0,0,0]',
    'Misalkan pembilang a dan penyebut b. Perkalian silang memberi 3(a + 2) = 2(b + 2) dan 2(a − 1) = b − 1. Susun ulang menjadi 3a + 2 = 2b dan b = 2a − 1.
Ganti b pada persamaan pertama. Dari 3a + 2 = 4a − 2 diperoleh a = 4, lalu b = 7. Selisihnya adalah 4/7 − 1/2 = 8/14 − 7/14 = 1/14.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-08',
    'TIU',
    'Berhitung',
    '2026',
    'Tanda koma desimal pada sebuah bilangan positif tanpa sengaja dipindah dua tempat ke kanan. Selisih antara hasil salah dan bilangan semula adalah 73,26. Berapa jumlah hasil salah dan bilangan semula?',
    '["74,00","73,26","80,66","75,26","74,74"]',
    '[0,0,0,0,5]',
    'Menggeser koma dua tempat ke kanan mengalikan nilai dengan 100. Sebut nilai semula x, maka selisihnya 100x − x = 99x. Jadi x = 73,26 ÷ 99 = 0,74.
Bilangan salahnya 74. Soal meminta penjumlahan, sehingga 74 + 0,74 = 74,74. Cek kembali dengan mengurangkan keduanya dan dapatkan 73,26.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-09',
    'TIU',
    'Deret angka',
    '2026',
    'Deret dimulai dengan 1, 4, 10, 22, 46, … . Selisih antarsuku membentuk barisan geometri dengan rasio tetap. Berapakah jumlah suku keenam dan ketujuh?',
    '["286","186","284","188","282"]',
    '[0,0,5,0,0]',
    'Barisan geometri berarti tiap nilai diperoleh dengan mengalikan nilai sebelumnya dengan angka tetap. Yang membentuk barisan itu di sini adalah selisihnya. Hitung 4 − 1 = 3, 10 − 4 = 6, lalu 12 dan 24.
Dua selisih berikutnya adalah 48 dan 96. Tambahkan secara berurutan sehingga suku keenam 46 + 48 = 94 dan ketujuh 94 + 96 = 190. Jumlah keduanya 284.',
    'https://openstax.org/books/contemporary-mathematics/pages/3-key-concepts',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-10',
    'TIU',
    'Deret angka',
    '2026',
    'Semua suku berupa bilangan positif. Sejak suku ketiga, hasil kali suatu suku dan suku dua tempat sebelumnya selalu sama dengan kuadrat suku di antaranya ditambah 1. Deretnya 1, 1, 2, 5, 13, …, …. Pilih pasangan suku keenam dan ketujuh secara berurutan.',
    '["34 lalu 89","35 lalu 94","34 lalu 88","33 lalu 84","34 lalu 90"]',
    '[5,0,0,0,0]',
    'Coba pada tiga angka 2, 5, 13. Hasil 2 × 13 = 26 sama dengan 5² + 1. Untuk memperoleh angka paling kanan, bagi kuadrat angka tengah ditambah satu dengan angka paling kiri.
Pada kelompok 5, 13, … diperoleh (169 + 1) ÷ 5 = 34. Geser satu tempat, lalu hitung (34² + 1) ÷ 13 = 1.157 ÷ 13 = 89. Angka 34 baru suku keenam.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-11',
    'TIU',
    'Perbandingan kuantitatif',
    '2026',
    'Sebuah pita dipotong menjadi dua bagian positif dengan panjang total 20 cm. P ialah hasil kali kedua panjang dalam cm². Q = 100 cm². Pernyataan mana yang berlaku untuk semua letak potongan?',
    '["P melebihi Q ketika salah satu bagian lebih panjang dari 15 cm.","P selalu sama dengan Q karena jumlah panjangnya tetap.","P dapat berada di kedua sisi Q bergantung pada arah pemotongan.","P selalu kurang dari Q termasuk saat kedua bagian sama.","P tidak pernah melebihi Q dan hanya menyamainya saat dua bagian sama panjang."]',
    '[0,0,0,0,5]',
    'Tulis dua panjang sebagai 10 + d dan 10 − d. Jika panjangnya 13 dan 7, misalnya, d bernilai 3. Cara ini menjaga jumlahnya tetap 20.
Kalikan kedua bentuk. Suku +10d dan −10d saling hapus, sehingga P = 100 − d². Kuadrat tidak mungkin negatif. Nilai terbesar 100 hanya tercapai ketika d = 0, yaitu dua bagian sepanjang 10 cm.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-12',
    'TIU',
    'Perbandingan kuantitatif',
    '2026',
    'Tiga tim mencatat lama menyelesaikan tiga pekerjaan dalam menit. P mencatat 8, 8, 20. Q mencatat 10, 12, 14. R mencatat 11, 11, 14. Syarat pertama adalah rata-rata paling rendah. Jika seri, pilih tim dengan selisih waktu terlama dan tercepat paling kecil. Tim mana yang dipilih dan mengapa?',
    '["R karena ketiganya seri pada rata-rata dan rentang R hanya 3 menit.","P dan R seri karena masing-masing mengulang satu catatan.","Q dan R seri karena waktu terlama sama.","Q karena waktu tengahnya sama dengan rata-ratanya.","P karena dua pekerjaannya selesai paling cepat."]',
    '[5,0,0,0,0]',
    'Hitung jumlah setiap baris. Ketiganya berjumlah 36 menit untuk tiga pekerjaan, sehingga rata-ratanya sama-sama 12 menit. Kita wajib memakai aturan kedua.
Rentang adalah nilai terbesar dikurangi yang terkecil. Rentang P = 20 − 8 = 12, Q = 14 − 10 = 4, dan R = 14 − 11 = 3. Meskipun waktu terlama Q dan R sama, waktu tercepatnya berbeda.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-13',
    'TIU',
    'Soal cerita',
    '2026',
    'Tersedia 17 kursi pelatihan bagi tiga cabang dengan 48, 32, dan 20 pendaftar. Kuota awal tiap cabang adalah bagian pendaftarnya dari semua pendaftar dikali 17. Berikan bagian bulat setiap kuota dahulu. Sisa kursi dibagikan satu per satu kepada cabang dengan sisa pecahan terbesar, maksimal satu tambahan per cabang. Bagaimana alokasi akhir sesuai urutan cabang?',
    '["9, 4, dan 4 kursi","8, 5, dan 4 kursi","7, 6, dan 4 kursi","8, 6, dan 3 kursi","9, 5, dan 3 kursi"]',
    '[0,0,0,5,0]',
    'Pendaftar berjumlah 100. Kalikan 17 dengan 48/100, 32/100, dan 20/100 sehingga didapat 8,16 lalu 5,44 dan 3,40. Bagian bulat memberi 8 + 5 + 3 = 16 kursi.
Untuk satu kursi tersisa, bandingkan bagian setelah koma. Sisa 0,44 lebih besar daripada 0,40 dan 0,16. Tambahan menjadi milik cabang kedua. Periksa jumlah akhir 8 + 6 + 3 = 17.',
    'https://openstax.org/books/contemporary-mathematics/pages/11-key-concepts',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-14',
    'TIU',
    'Soal cerita',
    '2026',
    'Sebanyak 60 kg buah segar mengandung 85% air berdasarkan massa. Buah dikeringkan hingga air tinggal 40% dari massa akhir. Seluruh zat selain air tetap. Berapa kilogram air yang menguap?',
    '["36 kg air menguap","24 kg air menguap","27 kg air menguap","45 kg air menguap","15 kg air menguap"]',
    '[0,0,0,5,0]',
    'Pegang besaran yang tidak berubah, yaitu zat selain air. Mula-mula massanya 15% × 60 = 9 kg. Setelah pengeringan, zat yang sama merupakan 60% dari massa akhir.
Jika 60% bernilai 9 kg, massa akhir ialah 9 ÷ 0,60 = 15 kg. Hanya air yang hilang, sehingga yang menguap 60 − 15 = 45 kg. Mengalikan selisih persentase dengan 60 mengabaikan perubahan massa total.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-15',
    'TIU',
    'Soal cerita',
    '2026',
    'Enam kartu undangan berbeda dimasukkan secara acak ke dalam enam amplop, satu kartu per amplop. Dua kartu bertanda khusus. Jika tiga amplop dipilih sekaligus, berapa banyak kelompok yang memuat tepat satu kartu khusus dari seluruh kemungkinan kelompok?',
    '["8 dari 20 kelompok amplop","12 dari 20 kelompok amplop","4 dari 20 kelompok amplop","16 dari 20 kelompok amplop","10 dari 20 kelompok amplop"]',
    '[0,5,0,0,0]',
    'Untuk memilih tiga dari enam tanpa memperhatikan urutan ada 6 × 5 × 4 ÷ (3 × 2 × 1) = 20 kelompok. Pembagian itu menghapus enam urutan untuk setiap kelompok yang sama.
Pilih satu kartu khusus dengan 2 cara. Dari empat kartu biasa pilih dua dengan 4 × 3 ÷ 2 = 6 cara. Ada 2 × 6 = 12 kelompok yang sesuai dari 20 kemungkinan, jadi peluangnya 12/20 = 3/5. Kelompok dengan dua kartu khusus tidak ikut dihitung.',
    'https://repositori.kemendikdasmen.go.id/25522/1/Limas%20Edisi%2034.pdf#page=25',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-16',
    'TIU',
    'Serial figural',
    '2026',
    'Jejak dimulai dari titik hitam. Setiap panel menambah satu ruas lurus tanpa menghapus ruas lama. Amati arah belokan dan jumlah sela antartitik yang dilalui. Ke mana ujung jejak bergerak berikutnya?',
    '["Turun dua sela","Naik satu sela","Turun tiga sela","Diagonal tiga sela ke kiri bawah","Turun satu sela"]',
    '[0,0,5,0,0]',
    'Baca dari pangkal berwarna hitam ke ujung berbentuk lingkaran. Jejak bergerak ke kanan, bawah, kiri, atas, lalu kanan. Setiap belokan adalah seperempat putaran ke kanan. Dari arah kanan, belokan berikutnya menuju bawah.
Panjang ruasnya 1, 1, 2, 2, 3 sela. Setiap panjang dipakai dua kali, jadi setelah tiga sela ke kanan masih ada tiga sela ke bawah. Hitung jarak antartitik, bukan banyak titik.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17',
    '/figural/skd26-jejak.png')
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-17',
    'TIU',
    'Analogi figural',
    '2026',
    'Dua contoh menunjukkan cara sebuah lambang bertingkat dicetak ulang. Hubungan antara bentuk dan ketebalan garis perlu dipertahankan sesuai contoh. Pilih hasil cetak lambang ketiga.',
    '["Bingkai persegi tebal dengan segitiga tipis di dalam","Bingkai segitiga tebal dengan lingkaran tipis di dalam","Bingkai lingkaran tipis dengan segitiga tebal di dalam","Bingkai lingkaran tebal dengan segitiga tipis di dalam","Bingkai lingkaran tebal dengan persegi tipis di dalam"]',
    '[0,0,0,5,0]',
    'Pada kedua contoh, bentuk yang semula kecil menjadi bingkai dan bentuk bingkai masuk ke tengah. Periksa juga garisnya. Bingkai hasil selalu tebal, bentuk kecil selalu tipis. Ketebalan mengikuti posisi.
Pada soal, lingkaran kecil harus menjadi bingkai tebal. Segitiga berpindah ke tengah dan digambar tipis. Opsi yang ikut memindahkan ketebalan bersama bentuk melanggar contoh.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17',
    '/figural/skd26-bingkai.png')
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tiu-18',
    'TIU',
    'Penalaran matriks',
    '2026',
    'Di setiap baris, tinggi batang dalam panel ketiga dihitung dari dua batang yang seposisi pada panel pertama dan kedua. Operasinya sama di semua posisi. Panel apa yang hilang?',
    '["Tinggi 3, 2, 1 dari kiri","Tinggi 3, 1, 2 dari kiri","Tinggi 2, 1, 3 dari kiri","Tinggi 1, 2, 3 dari kiri","Tinggi 1, 3, 2 dari kiri"]',
    '[0,5,0,0,0]',
    'Lihat baris teratas. Batang pertama setinggi 3 dan 1 menghasilkan 2. Pasangan 1 dan 4 menghasilkan 3. Aturannya adalah selisih tinggi, selalu angka yang lebih besar dikurangi yang lebih kecil.
Cek aturan itu pada baris kedua sebelum memakai baris terakhir. Di bawah ada pasangan 4 dengan 1, 2 dengan 3, lalu 1 dengan 3. Selisihnya berturut-turut 3, 1, dan 2. Urutan posisi tidak berubah.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=17',
    '/figural/skd26-batang.png')
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

-- TWK · 18 soal latihan orisinal

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-01',
    'TWK',
    'Empat konsensus',
    '2026',
    'Dalam diskusi kependudukan, seorang mahasiswa menganggap setiap penduduk Indonesia pasti mempunyai kewarganegaraan Indonesia. Contoh mana yang langsung membantah anggapan itu berdasarkan Pasal 26 UUD 1945?',
    '["Penumpang asing yang hanya transit dua jam di bandara Jakarta","Mahasiswa Indonesia yang menempuh pendidikan di Surabaya","Warga negara asing yang tinggal di negaranya dan membaca berita Indonesia","Warga negara Indonesia yang membuka usaha di Makassar","Peneliti berkewarganegaraan asing yang bertempat tinggal di Bandung"]',
    '[0,0,0,0,5]',
    'Untuk membantah kata “setiap”, cukup temukan satu penduduk yang tidak berkewarganegaraan Indonesia. Pasal 26 ayat (2) memasukkan orang asing yang bertempat tinggal di Indonesia sebagai penduduk.
Peneliti di Bandung memenuhi kedua syarat contoh penyangkal. Transit singkat hanya menunjukkan seseorang sedang berada di Indonesia, tanpa keterangan bahwa ia bertempat tinggal di sini.',
    'https://jdih.dpr.go.id/index/uu1945',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-02',
    'TWK',
    'Empat konsensus',
    '2026',
    'Dalam simulasi kenegaraan, MPR dan DPR sama-sama tidak dapat bersidang menjelang pengucapan sumpah Presiden dan Wakil Presiden. Susunan acara mana yang mengikuti mekanisme pengganti dalam Pasal 9 UUD 1945?',
    '["Di hadapan pimpinan DPR dengan pimpinan MK sebagai saksi","Di hadapan pimpinan MPR dengan pimpinan MA sebagai saksi","Di hadapan pimpinan MK dengan seluruh anggota MA sebagai saksi","Di hadapan pimpinan MA dengan pimpinan MPR sebagai saksi","Di hadapan pimpinan DPD dengan pimpinan DPR sebagai saksi"]',
    '[0,5,0,0,0]',
    'Perhatikan syarat pengecualiannya. Kedua lembaga yang biasa menjadi forum pengucapan sumpah tidak dapat mengadakan sidang. Pasal 9 ayat (2) menetapkan dua peran berbeda dalam kondisi ini.
Pimpinan MPR menjadi pihak yang dihadapi saat pengucapan sumpah. Pimpinan Mahkamah Agung menyaksikannya. Menukar keduanya mengubah susunan yang ditentukan meskipun nama lembaganya sama.',
    'https://jdih.dpr.go.id/index/uu1945',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-03',
    'TWK',
    'Empat konsensus',
    '2026',
    'Suatu naskah menyamakan “menyatakan keadaan bahaya” dengan “menentukan syarat dan akibat keadaan bahaya”. Menurut Pasal 12 UUD 1945, bagaimana membedakan keduanya?',
    '["Pernyataan dilakukan gubernur dan syaratnya cukup dicatat dalam instruksi menteri.","Pernyataan dilakukan MPR dan akibatnya ditetapkan dalam peraturan daerah.","Pernyataan dilakukan DPR, sedangkan syarat dan akibatnya ditetapkan oleh Presiden sendiri.","Pernyataan dan semua syaratnya ditentukan melalui putusan Mahkamah Konstitusi.","Pernyataan dilakukan Presiden, sedangkan syarat dan akibatnya ditetapkan dengan undang-undang."]',
    '[0,0,0,0,5]',
    'Pisahkan keputusan mengenai satu keadaan konkret dari aturan umum yang menjadi batas keputusan. UUD memberikan kewenangan menyatakan keadaan bahaya kepada Presiden.
Syarat untuk menyatakannya dan akibatnya harus ditetapkan dengan undang-undang. Jadi kewenangan menyatakan suatu keadaan tidak berarti bebas menentukan sendiri semua syaratnya.',
    'https://jdih.dpr.go.id/index/uu1945',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-04',
    'TWK',
    'Empat konsensus',
    '2026',
    'Pemandu museum menyebut semua anggota MPR dipilih sebagai anggota DPR. Seorang siswa ingin memperbaiki pernyataan itu tanpa menambahkan unsur keanggotaan yang sudah tidak tercantum dalam UUD 1945. Bagaimana susunan MPR menurut Pasal 2 ayat (1)?',
    '["Pimpinan DPR dan DPD saja karena keduanya mewakili anggota lain","Anggota DPD ditambah gubernur dan perwakilan kabinet","Anggota DPR bersama anggota DPD yang dipilih melalui pemilu","Seluruh anggota DPR ditambah ketua DPRD dari tiap provinsi","Anggota DPR beserta utusan golongan yang ditunjuk pemerintah"]',
    '[0,0,5,0,0]',
    'Pertanyaan menanyakan orang yang menjadi anggota, sehingga jangan tertukar antara seluruh anggota dan pimpinan. Pasal 2 ayat (1) memasukkan dua kelompok hasil pemilu, yaitu anggota DPR dan anggota DPD.
DPRD merupakan lembaga perwakilan di daerah. Menambahkan pimpinan DPRD atau utusan golongan ke dalam daftar itu tidak mengikuti susunan yang diminta.',
    'https://jdih.dpr.go.id/index/uu1945',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-05',
    'TWK',
    'Empat konsensus',
    '2026',
    'Sebuah infografik menyebut bahwa partai politik harus menunggu hasil pemilu sebelum mengusulkan pasangan calon Presiden dan Wakil Presiden untuk pemilu yang sama. Perbaikan mana yang sesuai Pasal 6A ayat (2) UUD 1945?',
    '["Pasangan baru diusulkan partai pemilik kursi terbanyak sesudah pemungutan suara pemilihan Presiden.","Partai politik peserta pemilu dapat mengusulkan pasangan sendiri atau bersama partai peserta lain sebelum pemilu dilaksanakan.","Pasangan ditunjuk oleh pimpinan MPR sebelum pendaftaran partai dimulai.","Gabungan partai menentukan Presiden terpilih lebih dahulu dan baru mengusulkan wakilnya.","Setiap pasangan diajukan oleh pemilih perseorangan sesudah penetapan daftar pemilih tetap."]',
    '[0,5,0,0,0]',
    'Bedakan pengusulan calon dari pemilihan pemenang. Nama pasangan harus tersedia agar rakyat dapat memilihnya. Pasal 6A ayat (2) menempatkan pengusulan sebelum pelaksanaan pemilu.
Pengusulnya adalah partai politik peserta pemilu, sendiri atau dalam gabungan. Pilihan yang meminta hasil pemungutan suara pemilihan Presiden terlebih dahulu membalik urutan proses.',
    'https://jdih.dpr.go.id/index/uu1945',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-06',
    'TWK',
    'Bahasa Indonesia',
    '2026',
    'Redaktur hendak mempertahankan kata penghubung pada awal kalimat dan menegaskan bahwa satu usul saja belum diterima. Manakah ejaan yang sesuai EYD V?',
    '["Meskipun rapat diperpanjang, satu usul pun belum diterima.","Meski-pun rapat diperpanjang, satu usul-pun belum diterima.","Meski pun rapat diperpanjang, satu usulpun belum diterima.","Meskipun rapat diperpanjang, satu usulpun belum diterima.","Meski pun rapat diperpanjang, satu usul pun belum diterima."]',
    '[5,0,0,0,0]',
    'Periksa fungsi “pun” di dua tempat. Dalam “meskipun”, seluruh kata berfungsi menghubungkan bagian kalimat yang menyatakan pertentangan. Bentuk penghubung itu ditulis serangkai.
Pada “satu usul pun”, partikel mempertegas makna satu usul saja. Partikel bebas itu ditulis terpisah. Menyamakan kedua penulisan justru membuat salah satu bagian keliru.',
    'https://ejaan.kemendikdasmen.go.id/eyd/penulisan-kata/partikel/',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-07',
    'TWK',
    'Bahasa Indonesia',
    '2026',
    'Teks arsip berbunyi “Petugas menyerah salinan pada hari itu.” Dalam kutipan langsung, penyunting perlu menambahkan akhiran -kan untuk memperbaiki kata kerja sekaligus menunjukkan bagian yang ia tambahkan. Bagaimana penulisannya?',
    '["“Petugas menyerahkan salinan pada hari itu.”","“Petugas [menyerahkan] salinan pada hari itu.”","“Petugas menyerah(kan) salinan pada hari itu.”","“Petugas menyerah[kan] salinan pada hari itu.”","“Petugas menyerah…kan salinan pada hari itu.”"]',
    '[0,0,0,5,0]',
    'Bedakan teks yang memang ada dari bagian yang disisipkan penyunting. Kata “menyerah” sudah terdapat dalam arsip. Yang perlu ditambahkan hanya tiga huruf terakhir.
EYD V menggunakan kurung siku untuk menandai koreksi atau tambahan dalam naskah orang lain. Mengapit seluruh kata akan memberi kesan bahwa bagian asalnya juga ditambahkan.',
    'https://ejaan.kemendikdasmen.go.id/eyd/penggunaan-tanda-baca/tanda-kurung-siku/',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-08',
    'TWK',
    'Bahasa Indonesia',
    '2026',
    'Seorang penulis memperkenalkan istilah maritim dan langsung memberi maknanya di dalam kalimat. Pilih penandaan makna kata yang mengikuti EYD V.',
    '["Nakhoda memeriksa haluan ‘bagian depan kapal’ sebelum berangkat.","Nakhoda memeriksa haluan [bagian depan kapal] sebelum berangkat.","Nakhoda memeriksa haluan “bagian depan kapal” sebelum berangkat.","Nakhoda memeriksa haluan /bagian depan kapal/ sebelum berangkat.","Nakhoda memeriksa ‘haluan bagian depan kapal’ sebelum berangkat."]',
    '[5,0,0,0,0]',
    'Frasa “bagian depan kapal” menjelaskan arti kata haluan. Penanda yang diminta adalah tanda petik tunggal untuk makna atau padanan kata.
Letakkan kedua tanda hanya di sekeliling penjelasan. Mengapit istilah beserta maknanya mengaburkan batas keduanya. Kurung siku lazim dipakai untuk tambahan penyunting dalam kutipan.',
    'https://ejaan.kemendikdasmen.go.id/eyd/penggunaan-tanda-baca/tanda-petik-tunggal/',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-09',
    'TWK',
    'Bahasa Indonesia',
    '2026',
    'Dalam laporan, frasa “badan usaha milik negara” dan “sumber daya manusia” masing-masing akan disingkat dengan mengambil huruf awal setiap kata. Pilih pasangan yang siap dipakai dalam naskah resmi.',
    '["Bumn dan Sdm","BUMN. dan SDM.","BUMN dan SDM","B.U.M.N. dan S.D.M.","BUMN dan sdm"]',
    '[0,0,5,0,0]',
    'Ambil huruf awal setiap unsur, sehingga urutannya B, U, M, N dan S, D, M. Untuk singkatan jenis ini EYD V memakai huruf kapital tanpa titik di antara huruf ataupun di akhir singkatan.
Kata lengkap yang ditulis dengan huruf kecil tidak membuat singkatannya ikut kecil. Titik penutup kalimat tetap dipakai bila kalimat memang berakhir di sana.',
    'https://ejaan.kemendikdasmen.go.id/eyd/penulisan-kata/singkatan-dan-akronim/',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-10',
    'TWK',
    'Integritas',
    '2026',
    'Dana pertemuan cukup untuk menyewa aula hotel. Ruang kantor tersedia, aksesnya setara, dan kapasitas serta peralatannya memenuhi semua kebutuhan. Tim memilih ruang kantor meskipun sewa hotel diizinkan. Nilai integritas apa yang paling langsung ditunjukkan oleh alasan keputusan ini?',
    '["Kedisiplinan karena acara diselenggarakan tepat waktu","Keberanian untuk menghadapi sanksi dari pemberi dana","Kemandirian karena semua pekerjaan ditangani tanpa bantuan","Kesederhanaan dalam menyesuaikan penggunaan sumber daya dengan kebutuhan","Keadilan melalui pembagian dana yang sama ke tiap peserta"]',
    '[0,0,0,5,0]',
    'Tentukan dahulu pembeda nyata kedua tempat. Kebutuhan acara sama-sama terpenuhi. Alasan memilih ruang kantor ialah menghindari pengeluaran tambahan yang tidak memberi manfaat sepadan.
Di antara nilai antikorupsi yang dijelaskan KPK, hal ini paling dekat dengan kesederhanaan. Tidak ada informasi mengenai ancaman sanksi, ketepatan waktu, atau pembagian dana.',
    'https://aclc.kpk.go.id/aksi-informasi/Eksplorasi/20220517-memahami-9-nilai-prinsip-antikorupsi',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-11',
    'TWK',
    'Integritas',
    '2026',
    'Setiap calon penerima beasiswa mendapat naskah anonim dari peserta lain untuk dinilai. Reni mengenali naskah miliknya sendiri akibat kesalahan pembagian. Penanganan mana yang paling menjaga integritas penilaian buta?',
    '["Beri naskah sendiri nilai tengah agar tidak terlalu menguntungkan diri.","Hentikan penilaian naskah itu dan minta pengelola menukarnya tanpa membuka identitas ke peserta lain.","Selesaikan penilaian lalu jelaskan kepemilikan jika hasilnya dipersoalkan.","Umumkan ciri naskah di grup agar semua orang bisa mengawasi nilai Reni.","Minta teman terdekat memberi nilai pengganti melalui akun Reni."]',
    '[0,5,0,0,0]',
    'Penilaian buta dirancang agar identitas penulis tidak memengaruhi penilaian. Di sini penilai sekaligus menjadi penerima manfaat langsung. Bahkan memilih nilai tengah tetap membiarkan pemilik menentukan nilainya sendiri.
Pengelola dapat mengalihkan naskah secara tercatat. Membuka ciri naskah di grup menghilangkan anonimitas bagi penilai lain. Meminjam akun juga mengaburkan pihak yang benar-benar menilai.',
    'https://aclc.kpk.go.id/aksi-informasi/Eksplorasi/20220513-hubungan-antara-gratifikasi-dan-konflik-kepentingan',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-12',
    'TWK',
    'Integritas',
    '2026',
    'Dalam ujian keterampilan individu, peserta boleh memakai buku petunjuk. Seorang peserta meminta rekannya mengerjakan bagian sulit, lalu mengatakan bahwa hasil akhir tetap tanggung jawabnya sendiri. Nilai antikorupsi manakah yang paling tepat untuk menjelaskan batas bantuan yang dilanggar?',
    '["Peduli, karena rekan diminta memperhatikan kesulitan peserta.","Adil, karena bagian ujian yang sulit seharusnya dibagikan sama rata.","Sederhana, karena memakai dua sumber bantuan menghabiskan lebih banyak biaya.","Disiplin, karena peserta menggunakan waktu melebihi batas ujian.","Mandiri, karena kemampuan yang harus ditunjukkan sendiri telah diserahkan kepada orang lain."]',
    '[0,0,0,0,5]',
    'Soal membedakan sarana yang boleh dipakai dari tindakan inti yang harus dilakukan sendiri. Membaca petunjuk masih membiarkan peserta mempraktikkan keterampilannya. Menyerahkan bagian sulit kepada teman menghilangkan bukti kemampuannya.
Janji untuk bertanggung jawab atas hasil tidak mengubah siapa yang mengerjakan. Kemandirian adalah pembeda paling langsung. Tidak ada informasi bahwa waktunya terlampaui.',
    'https://aclc.kpk.go.id/aksi-informasi/Eksplorasi/20220517-memahami-9-nilai-prinsip-antikorupsi',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-13',
    'TWK',
    'Nasionalisme',
    '2026',
    'Laporan diplomasi mencatat bahwa bahasa Indonesia ditetapkan sebagai salah satu bahasa resmi Konferensi Umum UNESCO pada sidang ke-42. Tim pelajar hendak menjelaskan makna pencapaian tersebut secara akurat. Rumusan mana yang tepat?',
    '["Seluruh negara anggota UNESCO wajib memakai bahasa Indonesia dalam kurikulum nasional.","Bahasa Indonesia menggantikan semua bahasa resmi yang digunakan dalam sidang UNESCO.","Setiap badan PBB kini wajib menyelenggarakan sidang dalam bahasa Indonesia.","Kedudukan bahasa Indonesia menguat dalam forum Konferensi Umum UNESCO sesuai lingkup keputusan itu.","Status tersebut mengubah bahasa pengantar utama setiap sekolah di luar negeri."]',
    '[0,0,0,5,0]',
    'Pisahkan nama forum dari organisasi yang lebih luas. Pengakuan yang dicatat dalam laporan Kementerian Luar Negeri berlaku pada Konferensi Umum UNESCO. Keberhasilan diplomasi bahasa dapat dibanggakan dengan menyebut lingkup itu secara tepat.
Keterangan tersebut tidak memuat kewajiban kurikulum, penggantian bahasa lain, ataupun perluasan ke semua badan PBB.',
    'https://kemlu.go.id/files/repositori/65405/173018767267209198e0b42_31__LKJ_Dit_Sosbud_OINB_2023.pdf#page=69',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-14',
    'TWK',
    'Nasionalisme',
    '2026',
    'Dalam pemetaan sejarah pelayaran Nusantara, laut antarpulau digambarkan sebagai ruang kosong yang memisahkan penduduk. Temuan mana yang paling kuat mendukung pembacaan wilayah Indonesia sebagai satu kesatuan kepulauan?',
    '["Foto beberapa pelabuhan tanpa tahun, lokasi, atau keterangan rute","Daftar luas setiap pulau yang disusun menurut besar wilayah daratannya","Catatan rute tetap yang menghubungkan produksi, permukiman, dan pertukaran pengetahuan antarpulau","Rekap kedalaman palung di luar jaringan pelayaran masyarakat","Daftar nama lama kapal yang pernah dibuat di satu galangan"]',
    '[0,0,5,0,0]',
    'Carilah bukti hubungan, sebab yang sedang diuji adalah anggapan bahwa laut semata-mata memisahkan. Catatan rute tetap memperlihatkan siapa terhubung dengan siapa dan untuk kegiatan apa.
Cara membaca keterhubungan itu sesuai dengan gagasan negara kepulauan berciri Nusantara dalam Pasal 25A UUD 1945. Luas pulau atau foto pelabuhan saja belum menunjukkan arus pertukaran.',
    'https://jdih.dpr.go.id/index/uu1945',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-15',
    'TWK',
    'Nasionalisme',
    '2026',
    'Sebuah perusahaan daerah mampu menyediakan air bersih bagi kotanya, tetapi pengambilan airnya mengurangi pasokan di wilayah hilir provinsi lain. Pembina lomba meminta satu ukuran keberhasilan yang mencerminkan kepentingan nasional. Ukuran mana yang paling tepat?',
    '["Perubahan akses air layak di hulu dan hilir dengan batas pemanfaatan yang menjaga ketersediaan berikutnya","Banyaknya permohonan sambungan baru di kota pengelola sejak pembukaan","Pertumbuhan penerimaan perusahaan pengelola di wilayah hulu dalam satu tahun","Jumlah kantor daerah yang memakai nama proyek pada laporan kinerja","Persentase anggaran daerah hulu yang berhasil dibelanjakan untuk proyek"]',
    '[5,0,0,0,0]',
    'Batas administrasi tidak menghentikan aliran air. Ukuran yang hanya melihat kota hulu dapat menunjukkan keberhasilan sekalipun kerugian dipindahkan ke warga hilir.
Kepentingan nasional dalam kasus ini menuntut penilaian manfaat lintas wilayah dan keberlanjutan. Pasal 33 ayat (3) dan (4) memberi dasar untuk membaca kemakmuran rakyat bersama dengan prinsip keberlanjutan.',
    'https://jdih.dpr.go.id/index/uu1945',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-16',
    'TWK',
    'Bela negara',
    '2026',
    'Tim pelajar sudah hafal nama lembaga pertahanan. Pembina ingin menilai perkembangan kemampuan awal bela negara, khususnya pengendalian emosi saat menghadapi kesulitan. Bukti mana yang paling sesuai?',
    '["Peserta menyelesaikan lintasan paling cepat ketika petunjuk selalu sama.","Peserta menyatakan bersedia mengikuti semua kegiatan semester berikutnya.","Dalam simulasi berulang, peserta makin mampu menenangkan diri dan memilih tindakan sesuai informasi saat rencana berubah.","Peserta dapat menyebut lebih banyak nama satuan setelah menonton dokumenter.","Peserta menambah koleksi lencana kegiatan dari banyak sekolah."]',
    '[0,0,5,0,0]',
    'Pertama, cocokkan bukti dengan kemampuan yang diminta. Permenhan 27 Tahun 2019 memuat kecerdasan emosional dan kemampuan menghadapi kesulitan dalam pembahasan kemampuan awal bela negara.
Perubahan perilaku yang diamati saat situasi berubah mengukur hal itu secara langsung. Kecepatan dalam kondisi tetap, hafalan, dan niat mengikuti kegiatan mengukur hal berbeda.',
    'https://www.kemhan.go.id/itjen/wp-content/uploads/2022/07/PERMENHAN-NOMOR-27-TAHUN-2019-PENYELENGGARAAN-PEMBINAAN-KESADARAN-BELA-NEGARA.pdf#page=13',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-17',
    'TWK',
    'Bela negara',
    '2026',
    'Rombongan mahasiswa Indonesia di luar negeri pindah dari satu wilayah kerja perwakilan RI ke wilayah lain. Dalam latihan kesiapsiagaan, mereka diminta mencari cara agar catatan keberadaan masing-masing tetap berguna bagi perwakilan yang tepat. Tindakan mana yang memenuhi tujuan itu?',
    '["Perbarui data kepindahan melalui layanan lapor diri resmi dan pastikan wilayah perwakilan sesuai domisili baru.","Ganti alamat di profil media sosial terbuka agar mudah ditemukan saat darurat.","Titipkan alamat kelompok kepada ketua angkatan tanpa mengubah pencatatan pribadi.","Pertahankan data lama sampai masa berlaku paspor berakhir.","Daftarkan satu nama per rombongan karena seluruh peserta berasal dari kampus yang sama."]',
    '[5,0,0,0,0]',
    'Lapor diri membantu perwakilan mengetahui keberadaan warga yang berada di wilayah kerjanya. Setelah pindah, pencatatan lama dapat mengarahkan upaya menghubungi warga ke wilayah yang keliru.
Informasi kepada teman dapat membantu komunikasi pribadi. Namun catatan resmi tiap orang perlu diperbarui melalui jalur yang disediakan. Membuka alamat kepada publik juga menambah paparan data pribadi.',
    'https://kemlu.go.id/id/beijing/pelindungan-wni',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-twk-18',
    'TWK',
    'Bela negara',
    '2026',
    'Sekelompok teknisi menyisihkan jam istirahat secara sukarela untuk memperbaiki perangkat belajar bagi anak-anak di pulau terluar. Semua bahan disediakan penyelenggara. Mereka menolak anggapan bahwa kontribusi baru bernilai bila berbentuk uang. Alasan mana yang paling tepat?',
    '["Nilai pengorbanan harus ditentukan dari harga barang yang dibeli sendiri oleh teknisi.","Setiap pekerjaan teknis otomatis termasuk tugas pertahanan militer.","Pengorbanan baru diakui bila relawan melepas penghasilan tetapnya.","Manfaat kegiatan ditentukan oleh jauhnya perjalanan dari tempat tinggal relawan.","Kerelaan memberikan waktu, tenaga, dan keahlian untuk kepentingan bangsa juga merupakan bentuk pengorbanan."]',
    '[0,0,0,0,5]',
    'Perhatikan apa yang benar-benar dilepaskan oleh teknisi. Bahan memang disediakan pihak lain, tetapi mereka menggunakan waktu pribadi dan menyumbangkan kemampuan untuk kepentingan bersama.
Dalam pembinaan bela negara, kerelaan berkorban juga dapat berbentuk sumbangan waktu, pikiran, dan tenaga. Besarnya belanja pribadi tidak menentukan sendiri nilai kontribusi.',
    'https://www.kemhan.go.id/itjen/wp-content/uploads/2022/07/PERMENHAN-NOMOR-27-TAHUN-2019-PENYELENGGARAAN-PEMBINAAN-KESADARAN-BELA-NEGARA.pdf#page=13',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

-- TKP · 18 soal latihan orisinal

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-01',
    'TKP',
    'Pelayanan publik',
    '2026',
    'Menjelang loket tutup, Anda menerima pengaduan tertulis. Lembar tanda terima sudah memuat identitas lengkap pengadu dan uraian keluhannya. Kolom tempat, waktu, nama penerima, dan tanda tangan masih kosong. Warga akan naik bus terakhir. Apa yang Anda lakukan?',
    '["Catat waktu di buku kantor dan bubuhkan stempel pada salinan warga.","Berikan nomor lacak sekarang dan tawarkan pengiriman bukti lengkap esok pagi.","Bacakan nomor pengaduan dan arahkan warga memotret halaman depan berkasnya.","Persilakan warga menitipkan berkas lalu mengambil tanda terima minggu depan.","Lengkapi empat kolom itu dan serahkan tanda terima sebelum warga pergi."]',
    '[3,4,2,1,5]',
    'Tanda terima memungkinkan warga menunjukkan apa yang diadukan, kepada siapa, di mana dan kapan. Pasal 44 UU Pelayanan Publik merinci unsur minimalnya. Empat kolom kosong itu bisa dilengkapi saat ini.
Nomor lacak membantu penelusuran, tetapi menunda bukti lengkap menambah ketidakpastian. Stempel atau foto halaman depan saja juga tidak menunjukkan seluruh unsur penerimaan.',
    'https://ombudsman.go.id/publikasi/unduh/6/UU_file_20171129_213537.pdf#page=33',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-02',
    'TKP',
    'Pelayanan publik',
    '2026',
    'Pada layanan penerjemahan dokumen, janji waktu adalah tiga hari kerja sejak naskah dinyatakan lengkap. Seorang pemohon membeli tiket berdasarkan tanggal unggah pertama. Naskahnya baru lengkap setelah perbaikan. Ia bertanya apakah perlu memindahkan perjalanan. Bagaimana Anda menjawab?',
    '["Hitung tenggat dari tanggal berkas lengkap bersama pemohon dan bahas cara pengambilan.","Sampaikan lama rata-rata penerjemahan pekan lalu agar ia menilai risikonya.","Jelaskan cara menghitung tiga hari kerja dan berikan kontak petugas pemantau.","Minta penerjemah mendahulukan berkas itu agar tiket pemohon tetap terpakai.","Sarankan tiket fleksibel sambil menunggu pemberitahuan otomatis dari sistem."]',
    '[5,3,4,1,2]',
    'Pemohon perlu membandingkan dua tanggal. Mulailah dari peristiwa yang benar, yaitu saat naskah lengkap. Gunakan kalender kerja dan bedakan tenggat dari perkiraan selesai lebih awal.
Menjelaskan aturan saja masih menyisakan hitungan yang memicu salah paham. Rata-rata bukan jaminan per kasus. Biaya tiket juga tidak otomatis memberi hak untuk mendahului antrean.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-03',
    'TKP',
    'Pelayanan publik',
    '2026',
    'Di lokasi layanan keliling, seorang pengunjung menunjukkan kuitansi pembelian tempat antre dari orang yang mengenakan rompi mirip petugas. Pendaftaran resmi gratis. Anda bertugas di meja informasi dan berwenang memeriksa daftar. Tindakan pertama yang paling membantu pengunjung tersebut?',
    '["Minta pengunjung menemukan penjual tempat antre itu sebelum kembali ke meja layanan.","Segera pasang tulisan pendaftaran gratis di pintu masuk lokasi layanan.","Antar ke titik daftar gratis dan berikan alamat unit penerima laporan pungutan.","Cek statusnya, jelaskan akses gratis dan bantu laporkan kuitansi itu.","Terima kuitansi sebagai pengganti nomor antre agar kerugian warga berkurang."]',
    '[2,3,4,5,1]',
    'Ada dua persoalan yang perlu dipisahkan, yaitu akses layanan dan dugaan pungutan. Cek dahulu apakah namanya sudah masuk agar ia tidak perlu mendaftar dua kali. Bantu pelaporan tanpa menjanjikan pengembalian uang yang di luar wewenang Anda.
Menunjukkan loket gratis cukup membantu, tetapi belum memastikan statusnya. Kuitansi pihak luar tidak menentukan urutan resmi.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-04',
    'TKP',
    'Jejaring kerja',
    '2026',
    'Universitas mitra bersedia meminjamkan laboratorium pelatihan. Kantor Anda membutuhkan 40 kursi, sedangkan kampus perlu tempat praktik bagi mahasiswa pendamping. Ruang hanya memuat 24 orang termasuk pendamping. Apa rancangan kerja sama yang Anda ajukan?',
    '["Ajukan penggunaan seluruh kursi bagi pegawai dan tunda pembahasan praktik mahasiswa.","Dua kelas berisi 20 peserta dengan mahasiswa mengamati rekaman kegiatan setelahnya.","Dua sesi, masing-masing 20 pegawai dengan empat mahasiswa yang bertugas mendampingi.","Seleksi 20 peserta terbaik untuk belajar bersama empat mahasiswa di laboratorium.","Satu kelas untuk 24 peserta dan sisanya mendapat modul karya mahasiswa."]',
    '[1,4,5,2,3]',
    'Tuliskan kebutuhan kedua pihak sebelum memilih jadwal. Dua kali 20 memenuhi target kantor. Empat tempat tersisa per sesi memberi mahasiswa ruang menjalankan tugas nyata tanpa melampaui kapasitas.
Mengamati rekaman tetap memberi bahan belajar, tetapi kesempatan berlatih mendampingi hilang. Memilih satu kelas saja mengurangi jumlah pegawai yang memperoleh praktik.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-05',
    'TKP',
    'Jejaring kerja',
    '2026',
    'Tiga lembaga menyusun atlas bahasa. Satu mengumpulkan rekaman, satu membuat peta, satu lagi membiayai pencetakan. Menjelang terbit, ketiganya ingin namanya paling menonjol. Anda memimpin pertemuan penyelesaian. Apa usul Anda?',
    '["Hitung ukuran logo menurut biaya yang dapat dibuktikan dengan kuitansi.","Tampilkan logo berukuran sama menurut abjad dan bagikan rancangan untuk disetujui.","Sepakati tata letak setara dan cantumkan peran yang dikonfirmasi tiap lembaga.","Gilir urutan nama lembaga pada edisi berikut sesuai jadwal penerbitan.","Serahkan urutan pencantuman kepada percetakan untuk menghindari keberpihakan."]',
    '[2,4,5,3,1]',
    'Perselisihan ini menyangkut pengakuan. Biaya pencetakan bisa dihitung dalam rupiah, sedangkan kerja lapangan dan pemetaan menghasilkan keluaran berbeda. Menuliskan peran memungkinkan pembaca melihat sumbangan nyata masing-masing.
Logo setara mengatasi persoalan tampilan, tetapi belum menjelaskan siapa yang mengerjakan apa. Rotasi juga bergantung pada edisi yang belum tentu terbit.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-06',
    'TKP',
    'Jejaring kerja',
    '2026',
    'Layanan konsultasi lintas instansi selalu bergantung pada seorang penghubung yang mengenal semua narasumber. Ia akan pindah tugas dalam dua minggu. Daftar kontak dinas sudah lengkap, tetapi mitra kerap hanya menanggapi orang yang dikenal. Bagaimana menjaga kesinambungan?',
    '["Kirim surat peralihan berisi nama penerus lalu minta konfirmasi dari tiap instansi.","Biarkan penerus mulai membangun hubungan saat permintaan berikutnya tiba.","Kenalkan penerus dan dampingi rujukan pertamanya bersama mitra.","Susun buku kontak menurut bidang keahlian dan bagikan kepada penerus.","Minta penghubung lama meneruskan pesan selama beberapa bulan dari unit barunya."]',
    '[4,1,5,3,2]',
    'Daftar kontak menjawab siapa yang dapat dihubungi. Hambatan di sini adalah kepercayaan terhadap orang baru. Perkenalan oleh penghubung lama memindahkan kepercayaan awal, lalu satu rujukan nyata menguji hubungan itu.
Surat resmi membantu pengakuan jabatan, tetapi tanda terima surat belum membuktikan bahwa mitra siap bekerja dengan penerus.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-07',
    'TKP',
    'Sosial budaya',
    '2026',
    'Nama beberapa tamu pada daftar wisuda mengikuti kebiasaan keluarga yang berbeda. Ada nama tunggal, ada pula nama keluarga di awal. Pembawa acara ingin memanggil semua orang dengan sopan tanpa salah menyebut. Bagaimana Anda menyiapkan daftar baca?',
    '["Gunakan nama lengkap seperti di ijazah dan latih pelafalan bersama petugas bahasa.","Pakai panduan urutan nama menurut negara asal setiap tamu undangan.","Kelompokkan nama yang sulit dibaca agar cukup diwakili satu panggilan bersama.","Ambil kata terakhir dari setiap nama sebagai sapaan dalam seluruh acara.","Konfirmasi sapaan dan cara baca tiap nama untuk daftar khusus pembawa acara."]',
    '[4,3,1,2,5]',
    'Urutan kata dalam nama tidak selalu menunjukkan nama keluarga. Orang dengan latar yang sama pun bisa memilih sapaan berbeda. Daftar baca terpisah memungkinkan penghormatan atas pilihan pribadi sambil menjaga dokumen resmi tetap akurat.
Latihan bersama petugas bahasa mengurangi salah ucap, tetapi belum mengonfirmasi sapaan yang dikehendaki orangnya.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-08',
    'TKP',
    'Sosial budaya',
    '2026',
    'Saat menyusun tata pamer, pengelola menawarkan agar benda warisan dua komunitas dipajang berdampingan sebagai lambang persatuan. Penjaga salah satu koleksi menjelaskan bahwa benda tertentu hanya boleh dilihat pada musim upacara. Pameran berlangsung di luar musim itu. Bagaimana Anda merespons?',
    '["Simpan benda itu dan sisakan tempat bagi penjelasan yang sudah disetujui pemiliknya.","Ganti benda asli dengan foto rinci dari berbagai sudut yang tersedia di arsip.","Pertahankan rencana semula karena kedua komunitas memperoleh ruang yang sama.","Atur jam kunjungan terbatas dengan didampingi penjaga koleksi dari komunitas itu.","Sepakati karya pengganti dan penjelasan batas adat bersama penjaga koleksi."]',
    '[4,2,1,3,5]',
    'Batas yang disampaikan menyangkut waktu melihat benda. Mengurangi jumlah penonton tidak mengubah musim. Foto juga belum tentu boleh ditampilkan.
Menyimpan benda dan memakai keterangan yang disetujui sudah menghormati batas. Mengajak penjaga memilih karya pengganti memberi komunitas kesempatan tambahan untuk hadir secara bermakna dalam pameran.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-09',
    'TKP',
    'Sosial budaya',
    '2026',
    'Pada pertemuan dua kelompok nelayan, satu kelompok biasa menunggu jeda panjang sebelum menyahut. Kelompok lain segera mengisi keheningan dengan gagasan baru. Akibatnya catatan rapat hampir seluruhnya berasal dari satu kelompok. Anda bertugas memandu. Apa yang Anda ubah?',
    '["Tunjuk satu juru bicara yang paling cepat merespons untuk merangkum kedua pihak.","Sepakati jeda berpikir dan giliran menanggapi tiap usul sebelum pindah bahasan.","Catat ketiadaan tanggapan saat jeda pertama sebagai persetujuan sementara.","Tambahkan waktu diskusi terbuka pada akhir acara dengan aturan yang sama.","Minta catatan tertulis dari peserta yang belum bicara untuk dilampirkan setelah rapat."]',
    '[2,5,1,3,4]',
    'Keheningan bisa berarti seseorang sedang menyusun jawaban. Bila setiap jeda langsung diisi, kelompok yang biasa menunggu kehilangan kesempatan untuk memengaruhi keputusan.
Catatan tertulis memperkaya arsip, tetapi datang setelah usul dibahas. Jeda yang disepakati dan giliran yang jelas membuat tanggapan masuk ketika keputusan masih bisa berubah.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-10',
    'TKP',
    'Teknologi informasi',
    '2026',
    'Aplikasi menyarankan penggabungan dua riwayat bantuan karena nama dan tanggal lahir sama. Nomor identitas yang sah berbeda, dan dua kantor asal memastikan keduanya orang berbeda. Anda berwenang menandai hasil pencocokan yang keliru. Pilihan Anda?',
    '["Tolak penggabungan kali ini dan minta operator berikut memeriksa kedua nomor.","Matikan seluruh saran penggabungan sambil menunggu penggantian aplikasi.","Tandai keduanya sebagai orang berbeda lalu uji ulang pencocokan.","Tambahkan pembeda buatan pada ejaan nama di salah satu profil resmi.","Satukan riwayat sementara lalu simpan nomor kedua dalam kolom catatan."]',
    '[4,3,5,2,1]',
    'Sistem pencocokan hanya mengusulkan kemiripan. Bukti dari kedua kantor sudah membedakan dua orang itu. Penanda pada pasangan data menjaga riwayat tetap terpisah dan pengujian ulang memastikan penanda bekerja.
Penolakan sekali mencegah kesalahan saat ini, tetapi operator lain bisa menerima saran yang sama. Mengubah nama merusak ketepatan data.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-11',
    'TKP',
    'Teknologi informasi',
    '2026',
    'Rapat video mingguan harus selalu dimulai pukul 09.00 waktu kota tuan rumah. Bulan depan kota itu mengubah jam karena pergantian musim, sementara Jakarta tetap. Kalender mendukung zona waktu kota. Bagaimana Anda mengatur undangannya?',
    '["Pasang pengingat kedua satu jam setelah jadwal tetap untuk seluruh peserta.","Jadwalkan menurut zona kota tuan rumah dan cek jam Jakarta setelah perubahan.","Gunakan selisih jam hari ini dan beri catatan agar peserta memeriksa sendiri bulan depan.","Buat dua seri dengan jam Jakarta yang dihitung manual untuk masing-masing musim.","Pertahankan pukul Jakarta yang sama dan ubah judul rapat menjadi waktu setempat."]',
    '[2,5,3,4,1]',
    'Yang harus tetap adalah angka 09.00 di kota penyelenggara. Zona berbasis kota membawa aturan perubahan jam, sedangkan selisih tetap hanya cocok selama satu musim. Periksa satu tanggal di tiap sisi perubahan agar kesalahan pengaturan terlihat.
Dua seri manual bisa benar, tetapi rawan salah batas tanggal dan harus dirawat ketika jadwal berubah.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-12',
    'TKP',
    'Teknologi informasi',
    '2026',
    'Portal membuka data bulanan dalam bentuk tabel. Nama sudah dihapus, tetapi kombinasi desa, pekerjaan langka dan usia masih menunjuk satu orang yang dikenal warga. Tujuan publikasi hanya membandingkan tren antarkecamatan. Apa usul Anda sebelum rilis?',
    '["Unggah rincian semula dengan pemberitahuan bahwa nama telah dihapus.","Sediakan tabel sebagai gambar agar pembaca tidak mudah mengurutkan datanya.","Ganti tiap nomor baris dengan kode acak yang berbeda setiap bulan.","Rilis rekap kecamatan setelah memeriksa risiko pada kelompok kecil.","Hilangkan kolom desa dan periksa gabungan usia serta pekerjaan sebelum mengunggah."]',
    '[1,2,3,5,4]',
    'Beberapa ciri biasa dapat menunjuk satu individu ketika digabung. Karena tujuan hanya tren kecamatan, jumlah per kecamatan sudah lebih sesuai daripada baris per orang. Kelompok yang sangat kecil tetap perlu diperiksa.
Menghapus desa mengurangi petunjuk lokasi, tetapi menyisakan rincian yang tidak dibutuhkan. Mengubah format gambar tidak menghilangkan informasi tersebut.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-13',
    'TKP',
    'Profesionalisme',
    '2026',
    'Indikator kinerja unit menghitung jumlah tiket yang ditutup. Satu keluhan kadang dipecah menjadi beberapa tiket untuk tim berbeda. Angka penutupan naik, padahal warga masih harus menghubungi kantor berulang kali. Anda menyiapkan evaluasi. Apa yang Anda sajikan?',
    '["Rinci jumlah tiket menurut tim agar beban kerja masing-masing terlihat.","Bandingkan jumlah tiket yang ditutup dengan bulan tersibuk tahun lalu.","Pertahankan angka tiket dan tambahkan hasil survei pengalaman beberapa pelapor.","Bandingkan tiket tertutup dengan keluhan asal yang sudah tuntas.","Tentukan target penutupan baru berdasarkan pertumbuhan jumlah tiket terakhir."]',
    '[3,2,4,5,1]',
    'Tiket adalah satuan pekerjaan petugas. Bagi warga, hasilnya baru terasa ketika seluruh keluhan selesai. Menautkan tiket memungkinkan Anda mengukur keduanya tanpa menghilangkan jejak pekerjaan tim.
Survei memberi konteks yang berguna, tetapi tidak langsung mengukur berapa keluhan yang terpecah dan belum tuntas. Kenaikan angka saja bisa berasal dari cara pencatatan.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-14',
    'TKP',
    'Profesionalisme',
    '2026',
    'Anda menjadi juru bahasa dalam perundingan. Seorang delegasi memakai istilah yang dapat bermakna “bersedia mempertimbangkan” atau “menyetujui”. Ketua hendak segera mencatat adanya kesepakatan. Anda boleh meminta klarifikasi singkat. Sikap terbaik?',
    '["Ikuti istilah yang biasa dipakai delegasi tersebut dalam pertemuan sebelumnya.","Pilih makna persetujuan karena seluruh peserta lain tampak siap menyepakati.","Gunakan makna yang lebih lemah lalu tanyakan maksud penutur saat jeda.","Sampaikan kedua kemungkinan makna dan beri tanda belum pasti pada catatan.","Minta penutur menegaskan tingkat komitmen sebelum ketua menetapkan rumusan."]',
    '[2,1,3,4,5]',
    'Juru bahasa menyampaikan maksud penutur. Perbedaan dua makna ini menentukan apakah janji sudah dibuat. Karena sumbernya hadir, klarifikasi langsung mencegah pencatatan keputusan yang keliru.
Menyebut kedua kemungkinan sudah jujur, tetapi membiarkan ketidakpastian yang bisa segera diselesaikan. Kebiasaan pertemuan lain tidak memastikan maksud hari ini.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-15',
    'TKP',
    'Profesionalisme',
    '2026',
    'Saat latihan evakuasi, petugas nyaris mengarahkan rombongan ke pintu yang terkunci. Ia segera mengoreksi jalur setelah melihat tanda kecil. Semua tiba tepat waktu. Anda menyusun laporan latihan. Apa yang perlu diutamakan?',
    '["Catat kejadian, benahi petunjuk lalu uji rute dengan petugas berbeda.","Nilai latihan berhasil penuh karena tidak ada yang terlambat mencapai tujuan.","Tambahkan pengarahan lisan khusus kepada petugas yang hampir salah jalan.","Laporkan kerancuan petunjuk dan minta pengelola gedung memperbesar tanda.","Rekam waktu tempuh dan bahas insiden itu secara informal setelah pelaporan."]',
    '[5,1,3,4,2]',
    'Koreksi spontan mencegah akibat buruk pada latihan ini. Petugas lain mungkin tidak melihat tanda kecil yang sama. Catatan kejadian membantu tim menemukan penyebab, sedangkan percobaan ulang mengukur apakah perbaikannya cukup jelas.
Memperbesar tanda adalah perbaikan yang masuk akal, tetapi belum menunjukkan bahwa orang yang belum mengenal rute dapat mengikutinya.',
    'https://ppid.menpan.go.id/profil/nilai-nilai-kemenpanrb',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-16',
    'TKP',
    'Anti radikalisme',
    '2026',
    'Seorang peserta pernah dijatuhi pembatasan kegiatan karena mengintimidasi orang yang berbeda pandangan. Masa pembatasan berakhir dan ia telah mengikuti pendampingan. Ia ingin kembali ke forum. Aturan mengizinkan penerimaan kembali setelah penilaian risiko. Bagaimana Anda mengelolanya?',
    '["Bersama pendamping, nilai perilaku terkini dan susun rencana kembali yang aman.","Terima langsung sebagai tanda perdamaian karena masa pembatasannya habis.","Minta peserta lama memilih secara tertutup apakah orang itu boleh hadir.","Perpanjang larangan secara otomatis demi menghindari perdebatan di forum.","Jadwalkan penilaian resmi dan tunggu hasilnya sebelum menawarkan kegiatan berikutnya."]',
    '[5,2,3,1,4]',
    'Masa pembatasan yang selesai membuka peluang kembali. Penilaian risiko tetap perlu didasarkan pada perilaku dan kesiapan saat ini. Rencana yang jelas bisa memuat batas interaksi, dukungan, dan cara meminta bantuan.
Menjadwalkan penilaian sudah sesuai aturan. Menyiapkan perlindungan saat kembali membuat tindak lanjut lebih lengkap. Pemungutan suara hanya mengukur penerimaan kelompok.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=18',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-17',
    'TKP',
    'Anti radikalisme',
    '2026',
    'Dalam lokakarya pencegahan kekerasan, fasilitator hendak memberi hadiah bagi kelas yang melaporkan paling banyak teman yang dianggap berpaham ekstrem. Anda meninjau rancangan lomba. Apa pengganti yang paling tepat?',
    '["Pertahankan target jumlah dan rahasiakan nama pengirim setiap laporan.","Nilai ketepatan peserta membedakan ancaman dan perbedaan pendapat lewat kasus rekaan.","Berikan nilai kelompok menurut banyaknya laporan yang lolos seleksi panitia.","Batasi laporan satu nama per peserta dan simpan hasilnya hanya untuk guru.","Ganti lomba dengan latihan menulis laporan berdasarkan fakta dari satu contoh ancaman."]',
    '[1,5,3,2,4]',
    'Hadiah berdasarkan jumlah menciptakan alasan untuk menuduh. Kasus rekaan memungkinkan peserta berlatih menilai perilaku tanpa menjadikan teman sebagai sasaran. Sertakan contoh ancaman dan contoh perbedaan pendapat yang sah.
Latihan menulis laporan faktual berguna setelah ancaman dikenali. Latihan membedakan kedua situasi juga menguji kapan laporan memang diperlukan.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=18',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);

WITH item(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path) AS (
  VALUES ('skd26-04-tkp-18',
    'TKP',
    'Anti radikalisme',
    '2026',
    'Panitia aksi damai membuka jalur bagi peserta yang ingin pulang lebih awal. Beberapa orang kemudian menutup jalur itu dan menuntut semua bertahan sampai tuntutan dipenuhi. Anda koordinator lapangan dan tim keamanan ada di dekat Anda. Apa prioritas Anda?',
    '["Koordinasikan pembukaan akses aman bersama petugas dan bantu yang ingin keluar.","Tunggu keputusan mayoritas peserta tentang kapan rombongan boleh meninggalkan lokasi.","Ajak penutup jalur merundingkan batas waktu aksi sebelum membahas akses keluar.","Gunakan pengeras suara untuk mengingatkan bahwa keikutsertaan bersifat sukarela.","Minta petugas menjaga jalur alternatif dan arahkan peserta keluar melalui jalur itu."]',
    '[5,1,2,3,4]',
    'Orang berhak mengikuti aksi secara sukarela. Menahan orang lain dengan menghalangi jalan keluar merupakan tindakan pemaksaan. Keselamatan dan kebebasan bergerak perlu dipulihkan dengan bantuan petugas yang berada di tempat.
Jalur alternatif yang aman bisa membantu, tetapi penghalangan di jalur utama masih terjadi. Dialog mengenai tuntutan bisa berlangsung setelah orang bebas bergerak.',
    'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf#page=18',
    NULL)
)
INSERT INTO questions (id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path)
SELECT * FROM item i
WHERE NOT EXISTS (
  SELECT 1 FROM questions q WHERE q.id = i.id OR
    (q.category = i.category AND (q.prompt = i.prompt COLLATE NOCASE OR q.image_path = i.image_path))
) AND NOT EXISTS (
  SELECT 1 FROM retired_questions r WHERE r.category = i.category
    AND r.is_image = (i.image_path IS NOT NULL) AND r.content = coalesce(i.image_path, i.prompt)
);
