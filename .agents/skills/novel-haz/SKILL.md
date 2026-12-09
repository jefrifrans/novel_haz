---
name: novel-haz
description: >-
  Panduan langkah demi langkah untuk menulis, mengembangkan, dan menyunting
  bab novel "HA - Z" dalam format LaTeX serta memverifikasi kompilasi PDF.
  Gunakan skill ini setiap kali pengguna meminta menulis draf bab, menambah adegan,
  atau merapikan naskah di folder chapters/.
---

# Workflow Penulisan Bab Novel HA - Z

Ikuti prosedur berikut setiap kali menulis atau merevisi bab di `chapters/`.

## Langkah Kerja

1. **Baca Konteks Sebelum Menulis**
   - Baca file target bab (misalnya `chapters/bab01.tex`) dan perhatikan poin pada `\ringkasanbab{...}`.
   - Baca bab sebelumnya (jika bukan Bab 1) untuk menjaga kesinambungan adegan, lokasi, dan suasana.
   - Rujuk [notes/karakter_dan_dunia.md](../../../notes/karakter_dan_dunia.md) dan [notes/adegan_klise_dan_log.md](../../../notes/adegan_klise_dan_log.md) agar detail karakter, motif struk kantin, dan gaya log Ha-Z tetap selaras.

2. **Tulis Narasi dengan Menjaga Ritme & Suara**
   - Pastikan fase suara Ha-Z sesuai posisi bab (Bab 1–7 hangat-analitis, Bab 8–9 getir-protektif, Bab 10–13 dingin-baku pasca-reset).
   - Jaga kontras antara aksi fisik Zidan yang minim kata, metafora konkret Zara, dan pembacaan sensorik Ha-Z.
   - Tempatkan narasi di bawah `\ringkasanbab{...}` tanpa menghapus blok kerangka tersebut.
   - Gunakan `\scenebreak` untuk jeda antar-adegan dan `\begin{hazlog} ... \end{hazlog}` untuk log sistem (1–3 blok per bab).

3. **Cek Kerapian LaTeX**
   - Pastikan kutip memakai `` ``...'' ``, tanda pisah memakai `---`, dan karakter `%`, `_`, `&` di-*escape* (`\%`, `\_`, `\&`).
   - Hindari karakter Unicode non-Latin (seperti huruf Arab mentah) yang tidak didukung `pdflatex`.

4. **Kompilasi & Verifikasi PDF**
   - Jalankan perintah build dari root proyek:
     ```bash
     latexmk -pdf -interaction=nonstopmode HA-Z.tex
     ```
   - Pastikan perintah keluar dengan kode `0`, tidak ada error LaTeX maupun warning `Overfull`/`Underfull \hbox` pada teks yang baru ditambahkan, dan `HA-Z.pdf` berhasil diperbarui.
