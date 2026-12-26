# DompetKu

Aplikasi pencatatan keuangan pribadi untuk mahasiswa menggunakan HTML, CSS, dan JavaScript murni.

## Cara menjalankan
1. Ekstrak file ZIP.
2. Buka folder `dompetku`.
3. Klik dua kali `index.html` atau buka melalui browser.
4. Pada halaman Ringkasan, gunakan formulir **Catat transaksi cepat** untuk mencatat pemasukan/pengeluaran.
5. Gunakan tombol `+` di kanan bawah untuk membuka formulir transaksi lengkap.

## Fitur
- Ringkasan saldo, pemasukan, pengeluaran, dan tren bulanan.
- Input transaksi cepat pada halaman utama.
- Pencatatan pemasukan, pengeluaran, dan transfer antar-dompet.
- Anggaran per kategori.
- Target tabungan, utang, dan piutang.
- Pengelolaan beberapa dompet/rekening.
- Ekspor transaksi CSV dan cadangan/pemulihan JSON.
- Tema terang dan gelap.

## Penyimpanan data
Data disimpan otomatis di `localStorage` browser pada perangkat yang digunakan. Data tidak otomatis tersinkron ke perangkat lain. Gunakan menu Data untuk membuat cadangan JSON secara berkala.

## Deploy ke Vercel
Unggah folder proyek ke repositori GitHub, lalu impor repositori tersebut di Vercel dengan Framework Preset `Other`.
