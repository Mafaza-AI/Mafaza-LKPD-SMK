GENERATOR PROMPT LKPD SMK UMUM - PAKET GITHUB PAGES

Isi paket:
- index.template.html : sumber halaman (berisi penanda alamat situs untuk pratinjau WhatsApp)
- index.html          : hasil jadi (dibuat ulang otomatis oleh deploy-github.bat)
- Mafaza_GP.png       : logo (transparan). Dipakai di kiri atas halaman, ikon tab browser, dan pratinjau WhatsApp
- deploy-github.bat   : skrip upload ke GitHub dan aktifkan Pages (untuk repository BARU)
- update-github.bat   : skrip memperbarui repository yang SUDAH ADA di GitHub
- .nojekyll           : agar GitHub Pages menayangkan file apa adanya

Cara pakai:
1. Ekstrak semua isi zip ke satu folder (jangan pisahkan file).
2. Pasang Git (https://git-scm.com/download/win). Opsional: GitHub CLI (https://cli.github.com) untuk mode otomatis.
3. Klik dua kali deploy-github.bat, isi username GitHub dan nama repository.
   Skrip otomatis mengisi alamat situs ke tag pratinjau (og:image) di index.html.
4. Mode otomatis (ada GitHub CLI): repository dibuat dan Pages diaktifkan sendiri.
   Mode manual: buat repository kosong di github.com/new, lalu ikuti petunjuk di layar.
5. Situs aktif di https://USERNAME.github.io/NAMA-REPO/ dalam 1-3 menit.

Pratinjau WhatsApp:
- Judul: Mafaza GP - Generator Prompt LKPD SMK Umum. Deskripsi: Generator Prompt Worksheet. Gambar: Mafaza_GP.png.
- WhatsApp menyimpan pratinjau lama. Jika belum berubah, kirim link dengan tambahan ?v=2 di belakangnya.
- Gambar pratinjau harus bisa dibuka publik, jadi repository harus Public.

Untuk update repository yang sudah ada: ekstrak zip, klik dua kali update-github.bat, isi username, nama repository, dan branch (biasanya main). Skrip mengunduh repository, menimpa file dengan versi terbaru, membuat index.html, lalu commit dan push. Jika tidak ada perubahan, tidak ada yang di-push.
Untuk mengubah isi halaman: edit index.template.html (bukan index.html).


Catatan versi LKPD SMK Umum:
- Kelas X, XI, XII SMK (usia 15-16, 16-17, 17-18 tahun). Kurikulum Merdeka: Fase E (kelas X) dan Fase F (kelas XI-XII).
- 21 mata pelajaran di luar konsentrasi keahlian: 6 Pendidikan Agama, Pancasila, Bahasa Indonesia, PJOK, Sejarah, Seni Budaya, Muatan Lokal, Matematika, Bahasa Inggris, Informatika, Koding dan KA (pilihan), Projek IPAS, Dasar-Dasar Program Keahlian (umum), PKK, PKL, dan Projek Kokurikuler.
- Sejarah dan PJOK tersedia kelas X-XI; Seni Budaya, Projek IPAS, dan Dasar Program Keahlian kelas X; PKK dan PKL kelas XI-XII; mapel lain kelas X-XII. Matematika, Bahasa Inggris, dan Informatika di kelas XI-XII bersifat penguatan/pilihan sesuai program keahlian sekolah.
- 1.066 paket siap pakai (480 topik; tiap topik punya paket utama, paket alternatif, dan sebagian versi Kartun Chibi).
- 115 jenis aktivitas, termasuk aktivitas dunia kerja: K3, SOP, audit 5R, inspeksi mutu, wawancara kerja, surat lamaran dan CV, jurnal PKL, analisis HPP dan titik impas, rencana usaha, konten promosi, Workplace English, dan lain-lain.
- 30 gaya visual yang disukai remaja (aesthetic notes, anime, webtoon, lo-fi, Y2K, pixel art, social media carousel, startup pitch deck, blueprint, industrial safety, dan lain-lain).
- Warna abu-abu diganti glow cyan datar (tanpa bayangan atau blur cahaya); teks pada tombol memakai warna gelap agar kontras.
- Menambah topik atau mapel: ubah tabel SB di index.template.html. Topik dipisah |, ~n memilih profil aktivitas ke-n, ~KODE KODE KODE KODE menentukan aktivitas langsung.

Fitur versi terbaru:
- Semua pilihan kosong saat halaman dibuka.
- Materi Sumber: unggah DOCX, PDF, atau TXT (atau tempel teks). DOCX dan TXT dibaca langsung di browser; PDF memakai pustaka pdf.js dari cdnjs sehingga perlu internet. Sekitar 3.000 karakter pertama disisipkan ke prompt, atau pilih "melampirkan file langsung ke AI".
- Centang "Jenis Aktivitas Rekomendasi AI" dan "Pengaturan Halaman Rekomendasi AI": aturan lokal di browser (bukan AI sungguhan) yang memilihkan aktivitas, jumlah, gaya, dan jumlah halaman sesuai paket, mapel, topik, kelas, dan materi. Mengubah pilihan sendiri melepas centang; membatalkan centang mengosongkan pilihan di panel itu.
- Angka di kanan tiap aktivitas = jumlah bagian aktivitas. Jumlah halaman membagi seluruh bagian ke N halaman (kosong = 1 bagian per halaman; maksimal sama dengan jumlah bagian).
- Kunci jawaban dibuat dari gambar halaman isi yang sudah jadi (lampirkan ke AI bersama prompt kunci), satu halaman kunci untuk tiap 3 halaman isi.
