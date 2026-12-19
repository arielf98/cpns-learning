-- Cocokkan naskah lama dan urutan jawaban sebelum mengaitkan diagram A–E.
CREATE TABLE figural_0010 (
  id TEXT PRIMARY KEY, old_prompt TEXT, old_options TEXT, weights TEXT,
  prompt TEXT, options TEXT
);

INSERT INTO figural_0010 VALUES
  ('skd26-kasus01-14', 'Setiap panel berisi tiga titik hitam atau putih. Dua panel pertama pada tiap baris ditumpuk tanpa digeser. Warna hasil di setiap posisi hanya bergantung pada dua warna di posisi itu. Baris 1 [●○●] [●●○] [○●●]. Baris 2 [○○●] [○●●] [○●○]. Baris 3 [●●○] [○●○] [?]. Panel apa yang hilang?', '["●○○","○○●","●●○","○●○","●○●"]', '[5,0,0,0,0]',
   'Dua panel pertama pada tiap baris ditumpuk tanpa digeser. Warna hasil di setiap posisi hanya bergantung pada dua warna di posisi itu. Panel mana yang melengkapi baris terakhir?', '["Hitam, putih, putih","Putih, putih, hitam","Hitam, hitam, putih","Putih, hitam, putih","Hitam, putih, hitam"]'),
  ('skd26-tiu02-32', 'Setiap langkah mengubah semua simbol lama secara serentak. Setiap ▲ menjadi ▲○ dan setiap ○ menjadi ▲. Deret dimulai dari [▲], [▲○], [▲○▲], [▲○▲▲○]. Panel berikutnya adalah …', '["▲○▲▲○▲○▲","▲○▲○▲▲○▲","▲▲○▲○▲▲○","▲○▲○▲○▲▲","▲○▲▲○▲▲○"]', '[5,0,0,0,0]',
   'Pada setiap langkah, semua simbol berubah serentak. Setiap segitiga menjadi segitiga diikuti lingkaran, sedangkan setiap lingkaran menjadi segitiga. Pilih panel berikutnya.', '["Lingkaran di posisi 2, 5, 7","Lingkaran di posisi 2, 4, 7","Lingkaran di posisi 3, 5, 8","Lingkaran di posisi 2, 4, 6","Lingkaran di posisi 2, 5, 8"]'),
  ('skd26-tiu02-33', 'Tanda / memisahkan baris sebuah panel, dibaca dari atas ke bawah. Pada contoh, [▲ ○ ■ / ◆ □ ●] berubah menjadi [▲ ◆ / ○ □ / ■ ●]. Gunakan pola perubahan yang sama. Bagaimana hasil untuk [★ ◇ / ■ △ / ○ ◆]?', '["★ ◇ ■ / △ ○ ◆","○ ■ ★ / ◆ △ ◇","◇ △ ◆ / ★ ■ ○","★ ■ ○ / ◇ △ ◆","◆ △ ◇ / ○ ■ ★"]', '[0,0,0,5,0]',
   'Terapkan aturan perubahan pada contoh ke panel di sebelah kanan. Pilih susunan yang tepat.', '["Baris atas bintang, belah ketupat, persegi","Baris atas lingkaran, persegi, bintang","Baris atas belah ketupat kosong, segitiga, belah ketupat isi","Baris atas bintang, persegi, lingkaran","Baris atas belah ketupat isi, segitiga, belah ketupat kosong"]'),
  ('skd26-tiu02-34', 'Pada kisi 3 × 3, setiap baris dan setiap kolom memuat satu lingkaran, satu segitiga, dan satu persegi. Tepat satu bentuk di tiap baris dan tiap kolom berwarna hitam. Baris 1 [● △ □], baris 2 [□ ○ ▲], baris 3 [△ ? ○]. Simbol apa yang mengisi tanda tanya?', '["■","□","●","△","▲"]', '[5,0,0,0,0]',
   'Setiap baris dan kolom harus memuat satu lingkaran, satu segitiga, dan satu persegi. Tepat satu bentuk di tiap baris dan kolom berwarna hitam. Bentuk mana yang mengisi tanda tanya?', '["Persegi hitam","Persegi kosong","Lingkaran hitam","Segitiga kosong","Segitiga hitam"]'),
  ('skd26-tiu02-35', 'Tiap baris mengikuti satu aturan yang sama untuk memilih dan mengurutkan bentuk dari dua panel pertama ke panel ketiga. Baris 1 [▲ ○ ◆] [◆ ▲ □] [▲ ◆]. Baris 2 [□ ○ ★] [★ ○ ▲] [○ ★]. Lengkapi baris 3 [◆ ★ ○ ▲ □] [□ ▲ ● ◆] [?].', '["□ ▲ ● ◆","□ ▲ ◆","★ ○","◆ ○ □","◆ ▲ □"]', '[0,0,0,0,5]',
   'Tiap baris mengikuti aturan yang sama untuk memilih dan mengurutkan bentuk dari dua panel pertama ke panel ketiga. Lengkapi baris terakhir.', '["Persegi, segitiga, lingkaran, belah ketupat","Persegi, segitiga, belah ketupat","Bintang, lingkaran","Belah ketupat, lingkaran, persegi","Belah ketupat, segitiga, persegi"]'),
  ('tiu-015', 'Urutan arah panah: ↑, →, ↓, ←, ↑, …. Panah berikutnya adalah …', '["→","←","↑","↓","↗"]', '[5,0,0,0,0]',
   'Ke arah mana panah berikutnya menunjuk?', '["Kanan","Kiri","Atas","Bawah","Kanan atas"]'),
  ('tiu-016', 'Urutan pola: ○, ▲▲, ○○○, ▲▲▲▲, …. Pola berikutnya adalah …', '["○○○○","▲▲▲▲▲▲","○○○○○○","○○○○○","▲▲▲▲▲"]', '[0,0,0,5,0]',
   'Gambar mana yang melanjutkan pola bentuk dan jumlah berikut?', '["4 lingkaran","6 segitiga","6 lingkaran","5 lingkaran","5 segitiga"]'),
  ('tiu-017', 'Urutan: ●○○○, ○●○○, ○○●○, ○○○●, …. Bentuk berikutnya adalah …', '["○○○○","●○○○","○●○○","○○○●","●●○○"]', '[0,5,0,0,0]',
   'Pilih susunan lingkaran berikutnya dalam deret.', '["Semua kosong","Posisi pertama terisi","Posisi kedua terisi","Posisi keempat terisi","Posisi pertama dan kedua terisi"]'),
  ('tiu-018', 'Perubahan ▲○ → ○▼ diterapkan dengan aturan yang sama pada ▶●. Hasilnya adalah …', '["◀●","●▶","▶●","○◀","●◀"]', '[0,0,0,0,5]',
   'Terapkan perubahan pada pasangan contoh. Gambar mana yang melengkapi pasangan di kanan?', '["Segitiga ke kiri, lingkaran isi","Lingkaran isi, segitiga ke kanan","Segitiga ke kanan, lingkaran isi","Lingkaran kosong, segitiga ke kiri","Lingkaran isi, segitiga ke kiri"]'),
  ('tiu-019', 'Perubahan □△○ → ■▲● mengikuti aturan yang sama dengan ○◇□ → ….', '["■◆●","●◇■","●◆■","◆●■","○◆□"]', '[0,0,5,0,0]',
   'Gambar mana yang melengkapi pasangan di kanan sesuai contoh?', '["Persegi isi, belah ketupat isi, lingkaran isi","Lingkaran isi, belah ketupat kosong, persegi isi","Lingkaran isi, belah ketupat isi, persegi isi","Belah ketupat isi, lingkaran isi, persegi isi","Lingkaran kosong, belah ketupat isi, persegi kosong"]'),
  ('tiu-020', 'Jika ▲●■ menjadi ■▲●, maka ○◇△ menjadi …', '["△○◇","◇△○","○△◇","△◇○","◇○△"]', '[5,0,0,0,0]',
   'Susunan mana yang melengkapi pasangan di kanan jika aturan pada contoh diterapkan?', '["Segitiga, lingkaran, belah ketupat","Belah ketupat, segitiga, lingkaran","Lingkaran, segitiga, belah ketupat","Segitiga, belah ketupat, lingkaran","Belah ketupat, lingkaran, segitiga"]'),
  ('tiu-021', 'Dalam kisi 2×2, baris pertama adalah [○, ○○]. Baris kedua dimulai dengan [▲▲, ?]. Kolom kanan selalu punya satu simbol lebih banyak. Isi sel kosong adalah …', '["▲▲","○○○","○▲▲","▲▲▲","▲"]', '[0,0,0,5,0]',
   'Kolom kanan selalu memiliki satu simbol lebih banyak daripada kolom kiri. Gambar mana yang mengisi sel kosong?', '["2 segitiga","3 lingkaran","1 lingkaran diikuti 2 segitiga","3 segitiga","1 segitiga"]'),
  ('tiu-022', 'Kisi 3×3 memiliki baris [↑ → ↓], [→ ↓ ←], dan [↓ ← ?]. Isi sel terakhir adalah …', '["↖","↑","→","↓","←"]', '[0,5,0,0,0]',
   'Panah mana yang melengkapi pola dalam kisi?', '["Kiri atas","Atas","Kanan","Bawah","Kiri"]'),
  ('tiu-023', 'Baris pada kisi adalah [● ○ ●], [■ □ ■], dan [▲ △ ?]. Isi sel terakhir adalah …', '["△","■","●","○","▲"]', '[0,0,0,0,5]',
   'Bentuk mana yang melengkapi sel kanan bawah?', '["Segitiga kosong","Persegi isi","Lingkaran isi","Lingkaran kosong","Segitiga isi"]'),
  ('tiu-027', 'Manakah yang berbeda jika ditinjau dari jumlah simetri lipat?', '["Segi empat dengan tepat dua sumbu simetri","Segitiga sama sisi","Persegi panjang bukan persegi","Belah ketupat bukan persegi","Elips bukan lingkaran"]', '[0,5,0,0,0]',
   'Bangun mana yang memiliki jumlah simetri lipat berbeda dari empat bangun lainnya?', '["Persegi panjang miring","Segitiga sama sisi","Persegi panjang mendatar","Belah ketupat","Elips"]'),
  ('tiu-048', 'Lengkapi kisi berikut. Baris pertama: [↑○, →○, ↓○]. Baris kedua: [→●, ↓●, ←●]. Baris ketiga: [↓○, ←○, ?]. Isi sel terakhir adalah …', '["→●","↓○","↑○","↑●","←○"]', '[0,0,5,0,0]',
   'Pasangan panah dan lingkaran mana yang melengkapi kisi?', '["Kanan, lingkaran isi","Bawah, lingkaran kosong","Atas, lingkaran kosong","Atas, lingkaran isi","Kiri, lingkaran kosong"]'),
  ('tiu-049', 'Setiap baris sebuah matriks memiliki tiga sel. Baris pertama: [▲▲, ●, ▲▲●]. Kedua: [■, ◆◆, ■◆◆]. Ketiga: [◇◇, ○○, ?]. Bentuk pada sel ketiga baris ketiga adalah …', '["◇○○○","◇◇○○","○○◇◇","◇○◇○","◇◇○"]', '[0,5,0,0,0]',
   'Susunan bentuk mana yang melengkapi baris terakhir pada matriks?', '["1 belah ketupat lalu 3 lingkaran","2 belah ketupat lalu 2 lingkaran","2 lingkaran lalu 2 belah ketupat","Belah ketupat dan lingkaran berselang-seling, diawali belah ketupat","2 belah ketupat lalu 1 lingkaran"]'),
  ('tiu-050', 'Pada sebuah matriks, baris pertama berisi [▶, ▶▶, ▶▶▶], baris kedua [▲▲, ▲▲▲, ▲▲▲▲], dan baris ketiga [◀◀◀, ◀◀◀◀, ?]. Lengkapi sel terakhir.', '["◀◀◀◀◀","◀◀◀◀","▲▲▲▲▲","▶▶▶▶▶","◀◀◀◀◀◀"]', '[5,0,0,0,0]',
   'Gambar mana yang melengkapi pola arah dan jumlah segitiga dalam matriks?', '["5 segitiga ke kiri","4 segitiga ke kiri","5 segitiga ke atas","5 segitiga ke kanan","6 segitiga ke kiri"]'),
  ('tiu-051', 'Transformasi yang sama berlaku pada kedua pasangan. Jika △■○ menjadi ●□▲, maka ◇●□ menjadi …', '["◆○■","□●◇","■●◆","◆●□","■○◆"]', '[0,0,0,0,5]',
   'Pilih hasil perubahan pada gambar di kanan dengan mengikuti aturan pada contoh.', '["Belah ketupat isi, lingkaran kosong, persegi isi","Persegi kosong, lingkaran isi, belah ketupat kosong","Persegi isi, lingkaran isi, belah ketupat isi","Belah ketupat isi, lingkaran isi, persegi kosong","Persegi isi, lingkaran kosong, belah ketupat isi"]'),
  ('tiu-052', 'Deret susunan berikut bergerak menurut aturan yang sama: ▲··●, ·▲●·, ·●▲·, ●··▲, …. Susunan berikutnya adalah …', '["●··▲","·●▲·","▲●··","▲··●","·▲●·"]', '[0,0,0,5,0]',
   'Pilih susunan berikutnya dalam deret. Titik kecil menandai posisi kosong.', '["Lingkaran di posisi 1, segitiga di posisi 4","Lingkaran di posisi 2, segitiga di posisi 3","Segitiga di posisi 1, lingkaran di posisi 2","Segitiga di posisi 1, lingkaran di posisi 4","Segitiga di posisi 2, lingkaran di posisi 3"]');

-- Jangan impor ulang versi teks dari paket lama setelah soal berganti ke PNG.
INSERT OR IGNORE INTO retired_questions(category, is_image, content)
SELECT q.category, 0, q.prompt
FROM questions q JOIN figural_0010 f ON q.id = f.id
WHERE q.category = 'TIU' AND q.image_path IS NULL
  AND q.prompt = f.old_prompt AND q.options = f.old_options AND q.weights = f.weights;

UPDATE questions AS q
SET image_path = '/figural/' || f.id || '.png', prompt = f.prompt, options = f.options
FROM figural_0010 AS f
WHERE q.id = f.id AND q.category = 'TIU' AND q.image_path IS NULL
  AND q.prompt = f.old_prompt AND q.options = f.old_options AND q.weights = f.weights;

DROP TABLE figural_0010;
