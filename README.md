# 🎓 Media Pembelajaran Interaktif K3 Dapur & Gudang (SafeKitchen)

Proyek media pembelajaran berbasis web (HTML5, Tailwind CSS, Vanilla JavaScript) mengenai **Keselamatan dan Kesehatan Kerja (K3)** untuk:
1. **Staff Kitchen** (Dapur operasional, cook, steward)
2. **Staff Gudang** (Dry storage, walk-in chiller & freezer, logistik bahan baku)

Dibuat khusus untuk memenuhi tugas perkuliahan dengan desain modern, responsif, dan interaktif.

---

## 📂 Struktur Folder Proyek

```text
media-pembelajaran-k3-dapur/
│
├── index.html            # Halaman utama media pembelajaran (Struktur & UI)
├── README.md             # Panduan lengkap penggunaan dan penyesuaian aset
│
├── css/
│   └── custom.css        # Gaya tambahan, animasi, dan format cetak sertifikat
│
├── js/
│   ├── data.js           # Database konten: Soal kuis, data Spot the Hazard, checklist APD
│   └── app.js            # Logika interaktif: Navigasi, simulasi, scoring kuis, e-sertifikat
│
└── assets/
    └── images/           # TEMPAT MENARUH ASET GAMBAR / ILUSTRASI ANDA
        └── README.md     # Panduan rekomendasi resolusi dan format gambar
```

---

## 🚀 Cara Menjalankan Media Pembelajaran

1. Buka folder:
   `C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur`
2. Klik ganda (**double click**) pada file `index.html`.
3. File akan langsung terbuka di browser favorit Anda (Google Chrome, Microsoft Edge, Firefox, Safari).
4. **Tanpa instalasi server apa pun (Zero Setup)** — langsung siap dipresentasikan di depan dosen dan rekan kelas!

---

## 🎨 Cara Memasang Aset Gambar / Ilustrasi Anda

Saat ini sistem sudah dilengkapi **ikon SVG Lucide dan tata letak elegan**, sehingga tampilan sudah terlihat rapi dan tidak kosong meskipun aset Anda belum dimasukkan.

Ketika ilustrasi/foto Anda sudah selesai dibuat:
1. Simpan gambar Anda ke dalam folder `assets/images/`.
2. Buka `index.html` menggunakan text editor (VS Code, Notepad, dll).
3. Cari tanda komentar `<!-- SLOT ASET GAMBAR ... -->`, contoh:
   ```html
   <!-- Ganti icon/placeholder dengan gambar Anda: -->
   <img src="assets/images/hero-kitchen.png" alt="Ilustrasi Dapur K3" class="w-full h-auto rounded-xl object-cover">
   ```

### Rekomendasi Nama Aset:
- `assets/images/hero-kitchen.png` (Banner Dapur & Gudang)
- `assets/images/knife-claw.png` (Teknik memegang pisau / The Claw)
- `assets/images/manual-handling.png` (Teknik angkat beban yang benar)
- `assets/images/fire-blanket.png` (Penggunaan APAR & Fire Blanket)
- `assets/images/cold-storage.png` (Pintu walk-in freezer & safety latch)

---

## ✏️ Cara Mengubah Data Mahasiswa (Identitas Tugas)

Buka file `index.html`, lalu cari bagian **SECTION: TENTANG & PENGEMBANG** (di baris ~450):
```html
<p><strong>Nama:</strong> [Isi Nama Anda]</p>
<p><strong>NIM:</strong> [Isi NIM Anda]</p>
<p><strong>Program Studi:</strong> [Isi Jurusan / Prodi Anda]</p>
<p><strong>Dosen Pengampu:</strong> [Isi Nama Dosen Pengampu]</p>
<p><strong>Institusi / Universitas:</strong> [Isi Nama Kampus]</p>
```
Ganti teks di dalam tanda kurung siku dengan data diri Anda yang sebenarnya.

---

## ✨ Fitur-Fitur Unggulan untuk Penilaian Dosen

1. **Modul K3 Lengkap Terstruktur**:
   - Khusus Kitchen (Pisau, Fryer/Minyak Panas, Slicer elektrik, Slip & Fall).
   - Khusus Gudang (Manual handling 4 langkah, walk-in chiller/freezer, penataan rak FIFO, chemical storage).
   - Penanggulangan Kebakaran (Api Kelas K, APAR Wet Chemical, Fire Blanket, metode PASS).
   - P3K Dapur (Penanganan luka bakar tanpa mitos odol, luka sayat, semburan kimia ke mata).
2. **Panduan APD Interaktif**:
   - Pemisahan APD Kitchen vs Gudang dengan satu klik.
   - Checklist interaktif pra-shift dengan penghitung otomatis.
3. **Mini Game "Spot the Hazard" (Cari Bahaya)**:
   - Pengguna mengidentifikasi 6 skenario bahaya tersembunyi dengan skor real-time dan efek perayaan (confetti) jika berhasil mengamankan semua bahaya.
4. **Kuis Evaluasi 10 Soal + Pembahasan**:
   - Skor otomatis real-time.
   - Pembahasan instan setiap kali peserta menjawab (edukatif).
5. **e-Sertifikat Kelulusan Otomatis**:
   - Jika nilai $\ge 70$, sistem mencetak sertifikat digital atas nama peserta lengkap dengan tanggal hari ini.
   - Tombol **"Cetak / Simpan PDF"** yang siap dicetak langsung via browser (*clean print layout*).
