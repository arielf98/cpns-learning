export const info = {
  TWK: {
    name: 'Tes Wawasan Kebangsaan', color: 'rose', icon: 'flag', count: 30, threshold: 65,
    description: 'Pancasila, konstitusi, dan penerapan nilai kebangsaan.',
    topics: {
      Nasionalisme: 'Cari tindakan yang memperkuat kepentingan bersama dan menghargai keragaman. Dalam soal situasional, perhatikan siapa yang terlibat dan bagaimana dampaknya terhadap persatuan.',
      Integritas: 'Uji kesesuaian tindakan dengan fakta, aturan, dan tanggung jawab. Pertimbangkan keterbukaan koreksi, dokumentasi, dan penanganan konflik kepentingan.',
      'Bela negara': 'Kontribusi warga mengikuti kemampuan, kewenangan, dan hukum. Dalam situasi darurat, perhatikan koordinasi, verifikasi informasi, dan keselamatan warga.',
      'Empat konsensus': 'Kenali peran Pancasila, UUD 1945, NKRI, dan Bhinneka Tunggal Ika. Hubungkan pertanyaan ke prinsip yang paling langsung diterapkan.',
      'Bahasa Indonesia': 'Cari subjek dan predikat yang jelas. Bedakan kata depan dari imbuhan, cek hubungan antargagasan, dan pertahankan informasi pokok saat meringkas.',
    },
  },
  TIU: {
    name: 'Tes Intelegensia Umum', color: 'violet', icon: 'brain', count: 35, threshold: 80,
    description: 'Logika verbal, hitungan, dan pola figural.',
    topics: {
      Silogisme: 'Tarik kesimpulan dari premis yang tersedia. Premis tentang sebagian anggota kelompok tidak menjamin sifat semua anggota kelompok.',
      'Penalaran induktif': 'Gunakan pola data untuk membuat dugaan terbatas. Bedakan kecenderungan dari kepastian sebab-akibat.',
      Analitis: 'Tuliskan syarat wajib terlebih dahulu. Tandai hubungan sebelum, sesudah, dan tepat berdampingan, lalu periksa setiap pilihan terhadap seluruh syarat.',
      Berhitung: 'Ikuti urutan operasi dan samakan satuan. Untuk persentase perubahan, tentukan besaran yang dipakai sebagai dasar.',
      'Deret angka': 'Periksa selisih atau rasio antarangka. Untuk deret yang tampak meloncat, coba pisahkan posisi ganjil dan genap.',
      'Perbandingan kuantitatif': 'Sederhanakan kedua besaran secara terpisah. Untuk selisih terarah, pertahankan urutan pengurangan.',
      'Soal cerita': 'Ubah informasi menjadi besaran dengan satuan yang jelas. Hitung jumlah kelompok sebelum mengalikannya dengan isi per kelompok.',
      'Serial figural': 'Perhatikan perubahan bentuk, jumlah, arah, dan posisi dari satu gambar ke gambar berikutnya.',
      'Analogi figural': 'Temukan aturan perubahan pada pasangan awal, kemudian terapkan aturan yang sama pada gambar berikutnya.',
      'Penalaran matriks': 'Periksa hubungan horizontal dan vertikal. Pilihan yang benar menjaga pola pada baris sekaligus kolom.',
      'Padanan kata': 'Kenali hubungan spesifik antarkata, misalnya alat dengan besaran yang diukur. Terapkan hubungan yang sama pada pasangan kedua.',
      'Ketidaksamaan figural': 'Uji satu ciri gambar dalam satu waktu, seperti jumlah sisi, simetri, isi, atau arah.',
    },
  },
  TKP: {
    name: 'Tes Karakteristik Pribadi', color: 'teal', icon: 'people', count: 45, threshold: 166,
    description: 'Pengambilan keputusan dan sikap dalam situasi kerja.',
    topics: {
      'Pelayanan publik': 'Cari respons yang ramah, tanggap, dan memberi penyelesaian konkret sesuai prosedur. Perhatikan akses, privasi, dan keadilan pelayanan.',
      'Jejaring kerja': 'Cari tindakan yang menyepakati tanggung jawab, melibatkan pihak terkait, dan memberi tindak lanjut yang jelas.',
      'Sosial budaya': 'Gunakan dialog dan konsultasi untuk menghormati keragaman. Perhatikan akses dan perlakuan yang setara.',
      'Teknologi informasi': 'Pertimbangkan manfaat teknologi, perlindungan data, dan prosedur yang berlaku. Untuk perubahan besar, pilih uji terkendali dan verifikasi.',
      Profesionalisme: 'Utamakan kualitas, akuntabilitas, dan batas kewenangan. Komunikasikan prioritas, risiko, serta tindak lanjut kepada pihak terkait.',
      'Anti radikalisme': 'Bedakan kritik atau perbedaan pandangan dari ajakan kekerasan. Gunakan klarifikasi dan saluran resmi secara proporsional, tanpa menyebarkan stigma.',
    },
  },
};

export const sourceNames = {
  '2024': 'Pola 2024',
  '2026': 'Kisi-kisi 2026',
  Tryout: 'Tryout publik',
  Mandiri: 'Soal mandiri',
};

const paths = {
  logo: '<path d="M3 4.5a1 1 0 0 1 1-1h4a4 4 0 0 1 4 4 4 4 0 0 1 4-4h4a1 1 0 0 1 1 1v12a1 1 0 0 1-1 1h-4a4 4 0 0 0-4 3 4 4 0 0 0-4-3H4a1 1 0 0 1-1-1z"/><path d="M12 7.5v13m-6-12h3m-3 4h3m6-4h3m-3 4h3"/>',
  home: '<rect x="3" y="3" width="7" height="7" rx="1.2"/><rect x="14" y="3" width="7" height="7" rx="1.2"/><rect x="3" y="14" width="7" height="7" rx="1.2"/><rect x="14" y="14" width="7" height="7" rx="1.2"/>',
  book: '<path d="M12 7.5c-2-3-5-3.5-9-3v14c4-.5 7 0 9 2 2-2 5-2.5 9-2v-14c-4-.5-7 0-9 3v13"/>',
  screen: '<rect x="3" y="4" width="18" height="13" rx="2"/><path d="m10 8 5 2.5-5 2.5zM8 21h8m-4-4v4"/>',
  history: '<path d="M3 12a9 9 0 1 1 2.8 6.5M3 16v-4h4m5-5v5l3 2"/>',
  stats: '<path d="M4 4v16h16M8 16v-3m5 3V9m5 7V6"/>',
  logout: '<path d="M11 20H5a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h6m4 4 4 4-4 4m-7-4h11"/>',
  flag: '<path d="M5 21V4c5-4 9 4 15 0v11c-6 4-10-4-15 0"/>',
  brain: '<path d="M12 19V6a3 3 0 0 0-5.9-.7 4 4 0 0 0-3 5.6 3 3 0 0 0 1 5.4A4 4 0 0 0 12 19Zm0-13a3 3 0 0 1 5.9-.7 4 4 0 0 1 3 5.6 3 3 0 0 1-1 5.4A4 4 0 0 1 12 19ZM6 11c0 2 1 3 3 3m9-3c0 2-1 3-3 3"/>',
  people: '<circle cx="9" cy="8" r="3"/><path d="M3 20v-2a4 4 0 0 1 4-4h4a4 4 0 0 1 4 4v2m2-15a3 3 0 0 1 0 6m1 3a4 4 0 0 1 3 4v2"/>',
  clock: '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>',
  list: '<path d="M9 6h12M9 12h12M9 18h12M3 6h1m-1 6h1m-1 6h1"/>',
  arrow: '<path d="M4 12h15m-6-6 6 6-6 6"/>',
  back: '<path d="M20 12H5m6-6-6 6 6 6"/>',
  chevron: '<path d="m9 6 6 6-6 6"/>',
  down: '<path d="m6 9 6 6 6-6"/>',
  check: '<path d="m5 12 4 4L19 6"/>',
  close: '<path d="m6 6 12 12M18 6 6 18"/>',
  plus: '<path d="M12 5v14M5 12h14"/>',
  rotate: '<path d="M20 8a8 8 0 0 0-14-2L4 8m0-4v4h4m-4 8a8 8 0 0 0 14 2l2-2m0 4v-4h-4"/>',
  edit: '<path d="m14 5 5 5M4 20l4-.8L20 7a2 2 0 0 0-3-3L5 16z"/>',
  search: '<circle cx="10.5" cy="10.5" r="5.5"/><path d="m15 15 5 5"/>',
  shield: '<path d="M12 22s8-4 8-11V5l-8-3-8 3v6c0 7 8 11 8 11z"/><path d="m9 12 2 2 4-4"/>',
  eye: '<path d="M2 12s4-6 10-6 10 6 10 6-4 6-10 6-10-6-10-6Z"/><circle cx="12" cy="12" r="2"/>',
  trophy: '<path d="M7 4h10v5c0 4-2 6-5 6s-5-2-5-6V4Zm0 2H3v2c0 2.5 2 4 4 4m10-6h4v2c0 2.5-2 4-4 4m-5 3v5m-4 0h8"/>',
  target: '<circle cx="12" cy="12" r="9"/><circle cx="12" cy="12" r="5"/><circle cx="12" cy="12" r="1"/>',
  info: '<circle cx="12" cy="12" r="9"/><path d="M12 11v5m0-8h.01"/>',
  bookmark: '<path d="M6 4h12v16l-6-4-6 4z"/>',
  pause: '<path d="M9 5v14m6-14v14"/>',
};

export const icon = (name, size = 20) => `<svg width="${size}" height="${size}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${paths[name] || ''}</svg>`;
