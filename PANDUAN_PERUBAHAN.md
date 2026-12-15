# Panduan: apa yang diubah & di mana

## Backend (api-apotekku) — dikembalikan ke versi user saja
Tidak ada role/admin. Tidak perlu migration tambahan selain `20261209000000_tambah_no_hp_user`.
Jalankan: `npx prisma migrate deploy` lalu `npm run seed`.

## Frontend (apotekku/lib) — letak perubahan tampilan
| Ingin mengubah…                         | Edit file |
|------------------------------------------|-----------|
| **Ikon** seluruh aplikasi (satu tempat)  | `config/app_icons.dart` |
| **Warna** merek, gradien                 | `config/app_colors.dart` |
| Gaya kartu, tombol, header, animasi, nav | `widgets/ui.dart` |
| Logo ApotekKu                            | `widgets/app_logo.dart` |
| Login / Register (kerangka)              | `widgets/auth_scaffold.dart`, `screens/login_screen.dart`, `screens/register_screen.dart` |
| Beranda (header, promo, kategori, produk)| `screens/beranda_tab.dart` |
| Keranjang & pembayaran                   | `screens/cart_screen.dart` |
| Riwayat & struk                          | `screens/riwayat_screen.dart`, `screens/transaksi_detail_screen.dart` |
| Profil                                   | `screens/profile_screen.dart` |
| Tab navigasi bawah                       | `screens/home_screen.dart` |
| Teks promo di Beranda                    | `_promos` di `screens/beranda_tab.dart` |

Contoh ganti gaya ikon: di `app_icons.dart`, ubah `static const IconData home = CupertinoIcons.house;`
menjadi ikon lain (mis. `Icons.home_outlined`). Semua layar ikut berubah.

## Ikon launcher aplikasi (opsional)
Tambahkan paket `flutter_launcher_icons` dan gambar logo 1024x1024 bila ingin ikon di layar HP diganti.
