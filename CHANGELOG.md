# Perubahan

## Backend (api-apotekku)
**Bug diperbaiki**
- `DELETE /api/obat/:id` menghapus data tetapi selalu membalas 404 → sekarang 200.
- `POST /api/obat` tanpa `id_kategori` menyebabkan 500 → sekarang 400 dengan pesan jelas (kategori divalidasi).
- Error Prisma (email duplikat, data tak ada, relasi salah, nilai terlalu besar) tidak lagi 500 → 409/404/400.
- Login tidak lagi menyamarkan error database sebagai "password salah".
- `PUT /api/obat/:id` untuk id tak ada → 404 (sebelumnya 500). Id non-angka → 400.

**Ditambahkan**
- Kolom `no_hp` pada user (+ migration `20261209000000_tambah_no_hp_user`), ikut di register/profil.
- Endpoint transaksi: `POST/GET /api/transaksi`, `GET /api/transaksi/:id` (detail + pembayaran + riwayat tersimpan atomik; harga & total dihitung server; user hanya melihat transaksi miliknya).
- `GET /api/obat?q=&id_kategori=` (cari & filter), respons obat memuat `nama_kategori`.
- Obat/kategori yang sudah dipakai transaksi tidak bisa dihapus (409) agar riwayat penjualan tidak hilang karena cascade.
- Validasi email/no. HP, 404 berbentuk JSON, JSON rusak → 400, `JWT_SECRET` wajib ada.
- `npm run seed` (data contoh), dokumentasi Swagger untuk Profil & Transaksi.

## Frontend (apotekku)
- Login/Register/Profil kini memakai API (sebelumnya akun palsu di memori); token disimpan & divalidasi saat app dibuka.
- Beranda memuat kategori & obat dari server (cari, filter, tarik untuk refresh).
- Baru: Keranjang + checkout, Riwayat & detail transaksi, Kelola Obat, Kelola Kategori, ubah password, Pengaturan Server.
- Token kedaluwarsa → otomatis kembali ke login. Pesan error server ditampilkan di aplikasi.
- Android: izin INTERNET + HTTP lokal; iOS/macOS: izin jaringan lokal. Dependensi: `http`, `shared_preferences`.
- Test bawaan "counter" (pasti gagal) diganti `test/logic_test.dart`.
