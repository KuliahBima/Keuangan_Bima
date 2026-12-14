# Bima Finance v4.1: panduan pasang (GitHub Pages + Supabase)

Isi folder:
- `index.html`: aplikasinya
- `config.js`: diisi alamat & kunci Supabase (langkah B5)
- `vendor/supabase.js`: library Supabase (jangan diubah)
- `sw.js`, `manifest.webmanifest`, `icons/`: supaya bisa dipasang di iPhone & jalan offline
- `supabase-setup.sql`: dijalankan sekali di Supabase (tidak wajib di-upload ke GitHub)

JANGAN upload file backup `.json` ke GitHub.

---------------------------------------------------------------
## A. Siapkan Supabase (database untuk sinkron), sekali saja
1. Buka https://supabase.com → **Start your project** → masuk pakai akun GitHub.
2. **New project**: nama `bima-finance`, buat *Database Password* (simpan baik-baik),
   Region: **Southeast Asia (Singapore)**, plan **Free** → Create.
3. Menu kiri **SQL Editor** → **New query** → tempel SELURUH isi `supabase-setup.sql` → **Run**.
   Harus muncul "Success".
4. Menu **Authentication → Users → Add user → Create new user**:
   isi email & password kamu, centang **Auto Confirm User** → Create user.
5. Matikan pendaftaran orang lain: **Authentication → Sign In / Providers** (di beberapa
   versi: Authentication → Settings) → matikan **Allow new users to sign up** → Save.
6. Ambil kunci: klik tombol **Connect** di atas (atau **Project Settings → API Keys**), salin:
   - **Project URL** (https://xxxx.supabase.co)
   - **Publishable key** (`sb_publishable_...`) atau kunci lama **anon** (`eyJ...`)
   ❌ JANGAN pakai kunci **secret** / **service_role**.

## B. Upload ke GitHub Pages
1. github.com → **New repository** → nama `bima-finance`, **Public**, centang *Add a README* → Create.
2. **Add file → Upload files** → seret SEMUA isi folder ini (termasuk folder `icons` dan `vendor`)
   → **Commit changes**.
3. **Settings → Pages** → Source **Deploy from a branch** → Branch **main** / **(root)** → Save.
4. Tunggu 1–2 menit → alamat: `https://USERNAME.github.io/bima-finance/`
5. Buka file **config.js** di repo → ikon pensil (Edit) → isi `supabaseUrl` dan `supabaseKey`
   dari langkah A6 (di dalam tanda kutip) → **Commit changes**.

## C. Pasang di iPhone (perangkat utama)
1. Buka alamat GitHub Pages di **Safari** → **Bagikan → Tambah ke Layar Utama**.
2. Buka app dari ikon → **Lainnya → Pengaturan → Pulihkan / import JSON** → pilih backup kamu.
3. Masih di Pengaturan, bagian **Sinkron cloud** → masuk dengan email & password dari A4.
   Data otomatis terkirim ke Supabase (status: "Tersinkron").

## D. Laptop
1. Buka alamat yang sama di browser → Pengaturan → **Sinkron cloud** → masuk.
2. Data dari HP otomatis muncul. Selanjutnya setiap kali app dibuka/kembali dilihat, data
   terbaru otomatis diambil.

---------------------------------------------------------------
## Cara kerja & tips
- **Offline tetap jalan.** Transaksi disimpan di HP dulu, lalu dikirim otomatis saat ada internet.
  Ikon awan di pojok kanan atas menunjukkan status (hijau = tersinkron, oranye = menunggu/offline).
- **Kalau data bentrok** (dua perangkat mengubah data sebelum sempat sinkron), app akan bertanya
  mau pakai data yang mana. Tidak ada yang tertimpa diam-diam.
- **Riwayat versi server:** Pengaturan → Sinkron cloud → *Riwayat versi server*, untuk
  mengembalikan data ke kondisi beberapa jam/hari lalu (otomatis, maksimal 1 versi per jam).
- **Project gratis Supabase bisa di-pause** kalau tidak dipakai sekitar seminggu. Kalau sinkron
  gagal terus, buka dashboard Supabase lalu klik **Restore/Resume project**. Data di HP tetap aman.
- Tetap simpan **backup JSON** sesekali (Pengaturan → Simpan backup → Simpan ke File).
- Setelah meng-update `index.html`, naikkan angka `VERSION` di `sw.js` (mis. bima-v4.1.0 → bima-v4.1.1).
