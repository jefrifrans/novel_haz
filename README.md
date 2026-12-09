# Novel HA - Z

Proyek penulisan novel **HA - Z** dalam format LaTeX agar mudah dikelola per bab dan dikompilasi menjadi PDF.

## Struktur Folder

- `HA-Z.tex` — Dokumen utama (halaman judul, epigraf, daftar isi, dan pemanggil semua bab).
- `preamble.tex` — Pengaturan ukuran kertas novel (A5), tipografi, dan macro khusus (`hazlog`, `ringkasanbab`, `scenebreak`).
- `chapters/` — File terpisah per bab (`bab01.tex` sampai `bab13.tex`).
- `notes/` — Catatan karakter, dinamika, motif, dan referensi adegan klise dari draf awal.

## Cara Menulis & Mengembangkan

1. Buka file bab yang ingin ditulis di folder `chapters/` (misalnya `chapters/bab01.tex`).
2. Tulis narasi cerita di bawah bagian `\ringkasanbab{...}`.
3. Gunakan macro yang sudah disediakan di `preamble.tex`:
   - `\begin{hazlog} ... \end{hazlog}` untuk menampilkan log sistem / notifikasi Ha-Z.
   - `\scenebreak` untuk pemisah antar-adegan (`* * *`).
4. Saat draf sudah selesai dan ingin mencetak PDF bersih tanpa kotak kerangka bab, ubah `\showoutlinetrue` menjadi `\showoutlinefalse` di `HA-Z.tex`.

## Cara Kompilasi ke PDF

- **Overleaf:** Upload seluruh isi repo (atau hubungkan via GitHub), lalu compile `HA-Z.tex`.
- **Lokal (TeX Live / MiKTeX / VS Code LaTeX Workshop):**
  ```bash
  pdflatex HA-Z.tex
  pdflatex HA-Z.tex
  ```
  *(Jalankan 2 kali agar Daftar Isi / `Table of Contents` muncul sempurna, atau gunakan `latexmk -pdf HA-Z.tex`.)*
