# Aturan Penulisan Novel "HA - Z"

Dokumen ini menjadi pedoman wajib setiap kali menulis, menyunting, atau merapikan naskah novel **HA - Z** di repositori ini.

## 1. Struktur Proyek & Referensi Wajib
- Dokumen utama: `HA-Z.tex` (pengaturan layout & macro di `preamble.tex`).
- Naskah bab: `chapters/bab01.tex` hingga `chapters/bab13.tex` (Bab 13 adalah akhir cerita; tidak ada Bab 14).
- PDF per bab: jalankan `./build_bab.sh` (semua) atau `./build_bab.sh <nomor>`; hasil di `pdf/babNN.pdf`.
- Catatan dunia, tokoh, motif, dan contoh log: `notes/karakter_dan_dunia.md` dan `notes/adegan_klise_dan_log.md`.

## 2. Suara Tokoh (*Character Voice*) & Pergeseran *Tone*
- **Ha-Z (POV / Pengamat):**
  - **Bab 1–7 (*Cozy Sci-Fi Romance*):** Kaku, analitis, terobsesi pada metrik (BPM, suhu kulit, persentase probabilitas), tetapi diam-diam mulai bias dan "tersesat" oleh interaksi Zara dan Zidan.
  - **Bab 8–9 (*Melankolia & Pengorbanan*):** Membawa beban hitung mundur reset 7 hari; monolog internal terasa getir dan protektif, namun tetap menjaga suara normal di depan Zara.
  - **Bab 10–13 (*Pasca-Reset / Angst*):** Wajib terasa **dingin, formal, baku, dan kosong** akibat *patch* sistem. Jangan pernah membuat Ha-Z versi baru terdengar hangat atau empatik lagi.
  - **Bab 13 (setelah lisensi dicabut & ruang server):** Narasi orang ketiga yang tenang dan menahan diri, karena Ha-Z sudah tidak aktif.
- **Zara:** Puitis dengan cara membumi, receh, dan sedikit absurd (metafora es batu mencair, struk kantin, benda sehari-hari). Hindari ceramah filsafat yang berat atau dialog melodramatis klise.
- **Zidan:** Mahasiswa Arsitektur/Teknik Sipil yang realistis, tenang, observatif, dan irit bicara. Perhatiannya ditunjukkan lewat **tindakan fisik/spasial** (memiringkan payung, menggeser potongan ayam, menyampirkan jaket, membuat sketsa/maket), bukan gombalan verbal.

## 3. Aturan Kontinuitas (*Continuity Guardrails*)
- **Motif Analog:** Buku fisik sastra klasik dan pembatas **kertas struk kantin** (berisi coretan sketsa Zidan atau metafora Zara) adalah komunikasi analog yang **tidak boleh bisa dipindai atau diprediksi oleh Ha-Z**.
- **Latar Dunia & Nama Kampus:** Berlatar di **Institut Technology Gajah**---kampus masa depan (taksi otonom, payung plasma, papan jadwal holografis) yang berpadu dengan ruang kampus klasik (perpustakaan buku fisik, kantin, selasar hujan, ruang diskusi malam).
- **Perangkat Ha-Z (Kanon):** Terpasang pada **kacamata AR tipis + *earpiece*** milik Zara (bukan jam tangan). Kacamata AR berfungsi sebagai ``mata kedua'' POV Ha-Z, sedangkan *earpiece* (dan sensor in-ear/pelipis) memantau biometrik serta berbisik saat kacamata dilepas (seperti ketika Zara ketiduran di Bab 3 dan Bab 9). Momen **melepas kacamata AR dan *earpiece*** di Bab 6 dan gerbang kelulusan Bab 13 harus dijaga sebagai simbol kebebasan/perpisahan dari lapisan digital.
- **Detail Kanon yang Harus Konsisten:**
  - Kontak fisik pertama: 1,4 detik, suhu kulit naik 0,8 °C, detak jantung Zara 74 $\rightarrow$ 112 BPM.
  - Payung di selasar: kemiringan $15^\circ$, 42\% bahu kiri Zidan basah.
  - Ruang diskusi malam: Zidan menatap wajah Zara 18 detik (probabilitas menghafal struktur wajah 89,4\%).
  - Klimaks Bab 6: peluang Zara menemukan Zidan tanpa navigasi Ha-Z adalah 3,2\%.
  - Reset Bab 8–10: hitung mundur 7 hari; pagi pasca-reset menyebut peningkatan fokus kafein 14\%.
  - Pergeseran makna nama: *Heuristic-Z* $\rightarrow$ *Hazz* (keberuntungan takdir).
- **Larangan *Deus Ex Machina*:** Di Bab 11–13, Ha-Z lama tidak boleh tiba-tiba hidup kembali atau memiliki cadangan memori tersembunyi.

## 4. Gaya Narasi & Takaran Log
- ***Show, Don't Tell*:** Tampilkan emosi lewat respons fisik, jeda dialog, tindakan kecil, dan pembacaan sensorik Ha-Z—bukan pernyataan langsung seperti "Zara merasa jatuh cinta".
- **Takaran `hazlog`:** Gunakan `\begin{hazlog} ... \end{hazlog}` secukupnya (ideal 1–3 blok per bab pada momen kontras/klimaks) agar ritme narasi tetap mengalir.
- **Kontras Bahasa:** Dialog mahasiswa menggunakan bahasa Indonesia kasual yang natural (sesuai EYD V), sedangkan ucapan formal/log Ha-Z menggunakan gaya teknis-baku.

## 5. Aturan Teknis LaTeX & Verifikasi
- Gunakan macro proyek yang tersedia di `preamble.tex`:
  - `\begin{hazlog} ... \end{hazlog}` untuk log sistem Ha-Z.
  - `\scenebreak` untuk pemisah antar-adegan (`* * *`).
- Gunakan tanda kutip LaTeX yang benar (`` ``...'' ``), *em-dash* (`---`), dan *escape* karakter khusus (`\%`, `\_`, `\&`).
- Jangan menulis huruf Arab mentah di dalam file `.tex` selama dokumen dikompilasi dengan `pdflatex`; gunakan `\textit{Hazz}`.
- Jangan hapus blok `\ringkasanbab{...}` di awal file bab saat menulis draf (tampilannya dikontrol lewat `\showoutlinetrue` / `\showoutlinefalse` di `HA-Z.tex`).
- **Wajib Build Check:** Setiap selesai menulis atau menyunting file bab, jalankan `latexmk -pdf -interaction=nonstopmode HA-Z.tex` dan pastikan PDF terkompilasi tanpa error maupun warning baru.
