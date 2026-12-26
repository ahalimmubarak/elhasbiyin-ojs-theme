# Scholar Modern — OJS 3.5 Theme (`themenew`)

Tema mandiri (*standalone theme*) modern dan responsif untuk **Open Journal Systems (OJS) 3.5**, dirancang untuk **El-Hasbiyin Journal of Ecotheology** — **Institut Islam El-Hasbiyin Muaro Jambi**.

Dibangun di atas **Bootstrap 5.3.3** & **Bootstrap Icons 1.11.3** lokal (offline) dengan palet warna resmi brand El-Hasbiyin (`#0B5E3F` / `#084730`).

---

## Fitur Utama

- **Standalone Bootstrap 5.3.3 Lokal:** Cepat, responsif, tanpa konflik CSS dengan *Default Theme*, dan tidak bergantung pada CDN untuk Bootstrap CSS/JS & ikon.
- **Palet Warna Resmi El-Hasbiyin:** Default `#0B5E3F` (Primary) dan `#084730` (Accent/Hover) yang dapat diubah lewat dashboard OJS.
- **Tipografi Jurnal Internasional:** Default **Source Serif 4 + Inter**, disertai opsi **Merriweather + Inter**, *Modern Sans-Serif*, *Academic Editorial*, dan *Classic Serif*.
- **Header Bergambar + Gradasi Transparan:** Otomatis menampilkan *Homepage Image* sebagai latar header dengan gradasi halus kiri-ke-kanan di belakang logo dan menyembunyikan duplikasi gambar di isi beranda.
- **Compact Single-Row Sticky Header:** Saat halaman digulir turun di desktop, header otomatis beralih halus menjadi 1 baris ringkas tanpa loncatan layout (*zero-blip*).
- **Badge Indeksasi Sidebar:** Menampilkan 6 logo indeksasi lokal (**SINTA, Scopus, DOAJ, Garuda, Crossref, Google Scholar**) yang dapat diaktifkan/nonaktifkan dari pengaturan tema.
- **PDF Viewer Fullscreen (`100vh`):** Bar judul tetap dengan tombol kembali dan tombol unduh, serta tampilan PDF layar penuh.
- **UX Membaca Artikel:** *Reading progress bar* di halaman artikel, tombol *Back-to-Top* dengan Bootstrap Icon `chevron-up`, dan dukungan penuh untuk semua halaman fallback OJS (*Search, Archives, Announcements, Login, Register, Editorial Masthead*).
- **Dukungan Multibahasa:** Tersedia lokalisasi bahasa Inggris (`locale/en/locale.po`) dan Indonesia (`locale/id/locale.po`).

---

## Struktur Folder

```text
themenew/
├── index.php                        # Entrypoint plugin OJS 3.5 (PSR-4)
├── ThemenewThemePlugin.php          # Kelas utama tema, opsi, aset, dan hook
├── version.xml                      # Metadata versi plugin OJS
├── locale/
│   ├── en/locale.po                 # Terjemahan bahasa Inggris
│   └── id/locale.po                 # Terjemahan bahasa Indonesia
├── styles/
│   ├── themenew.css                 # Gaya kustom Bootstrap 5 & kompatibilitas OJS
│   └── lib/
│       ├── bootstrap.min.css        # Bootstrap 5.3.3 lokal
│       └── bootstrap-icons/         # Bootstrap Icons 1.11.3 lokal (CSS + WOFF/WOFF2)
├── js/
│   ├── themenew.js                  # Sticky header, reading progress bar, back-to-top
│   └── lib/
│       └── bootstrap.bundle.min.js  # Bootstrap 5.3.3 JS bundle lokal
├── images/
│   └── indexing/                    # Logo SINTA, Scopus, DOAJ, Garuda, Crossref, Google Scholar
└── templates/
    └── frontend/
        ├── components/
        │   ├── header.tpl           # Header & navbar Bootstrap 5
        │   ├── footer.tpl           # Layout sidebar + footer 4 kolom
        │   ├── navigationMenu.tpl   # Menu navigasi & dropdown Bootstrap 5
        │   └── indexingBadges.tpl   # Blok badge indeksasi sidebar
        └── objects/
            └── article_summary.tpl  # Kartu ringkasan artikel Bootstrap 5
```

---

## Instalasi di OJS 3.5

### 1. Clone ke Folder Tema OJS
```bash
cd /path/to/ojs/plugins/themes
git clone https://github.com/ahalimmubarak/elhasbiyin-ojs-theme.git themenew
```

> **Penting:** Nama folder wajib **`themenew`** agar sesuai dengan `<application>themenew</application>` pada `version.xml` dan namespace `APP\plugins\themes\themenew`.

### 2. Aktifkan di Dashboard OJS
1. Login sebagai **Administrator** atau **Journal Manager**.
2. Buka **Settings → Website → Plugins → Theme Plugins**, centang **Scholar Modern (Bootstrap 5)**.
3. Buka **Settings → Website → Appearance → Theme**, pilih **Scholar Modern (Bootstrap 5)**, lalu klik **Save**.
4. Bersihkan cache lewat **Administration → Clear Template Cache** bila diperlukan.

### 3. Kustomisasi Link Indeksasi
Edit URL profil jurnal Anda di `templates/frontend/components/indexingBadges.tpl` untuk masing-masing lembaga indeksasi (SINTA, Scopus, DOAJ, Garuda, Crossref, Google Scholar).

---

## Pembaruan Tema di Server Produksi

```bash
cd /path/to/ojs/plugins/themes/themenew
git pull origin main
```
Lalu bersihkan cache template melalui **Administration → Clear Template Cache**.

---

## Lisensi
Didistribusikan di bawah lisensi **GNU GPL v3**, selaras dengan Open Journal Systems (PKP).
