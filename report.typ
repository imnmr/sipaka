#set page(
  paper: "a4",
  margin: (x: 2.5cm, y: 2.5cm),
  footer: context[
    #set text(
      size: 11pt,
      fill: luma(100),
    )

    Mythos 5 #h(1fr)
    _Laporan Proyek SIPAKA_ #h(8pt)
    #box(
      width: 1.75em,
      height: 1.75em,
      fill: luma(240),
      baseline: 30%,
      [
        #set text(fill: black)
        #align(center + horizon, counter(page).display())
      ],
    )
  ]
)

#set text(
  font: "Inter",
  size: 12pt,
  fill: luma(30),
  lang: "id",
  hyphenate: true,
)

#set par(
  spacing: 1.35em,
  leading: 0.75em,
  justify: true,
)

#set heading(numbering: "1.1.")
#show heading: set text(fill: black)
#show heading: set block(above: 1.75em, below: 1.2em)
#show heading.where(level: 1): set text(size: 16pt)
#show heading.where(level: 1): it => {
  for kind in query(figure).map(f => f.kind).dedup() {
    counter(figure.where(kind: kind)).update(0)
  }
  it
}

#show link: underline
#show link: set text(fill: blue)

#set figure(
  gap: 1em,
  numbering: (..nums) => {
    let h = counter(heading).get().first()
    numbering("1.1", h, ..nums)
  }
)
#show figure: set block(breakable: true)
#show figure.where(kind: image): set figure(supplement: "Gambar")
#show figure.where(kind: table): set figure(supplement: "Tabel")
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.caption: it => [
  #set text(size: 0.9em)
  #it.supplement #it.counter.display(it.numbering). #it.body
]

#set table(
  inset: (0.6em, 0.6em),
  stroke: 0.5pt + luma(180),
  align: (x, y) => {
    if y == 0 { center + horizon } else { left }
  }
)
#show table: set text(size: 11pt)
#show table: set par(leading: 0.65em, justify: false)

#set table.cell(breakable: false)
#show table.cell.where(y: 0): strong

#set table.header(repeat: false)

// =============================================================================

#block[
  #set text(size: 24pt, weight: 800)
  Laporan Proyek SIPAKA
]
#block(above: 1.1em, below: 2em)[
  #set text(size: 0.9em, weight: 300, fill: luma(75))
  Sistem Informasi Pelacakan Amandemen, Kodifikasi, dan Advokasi
]

Disusun oleh kelompok Mythos 5:

- Arya Eki Nur Seputro (160425152)
- Jovan Abel Mulyanto (160425011)
- Jevon Aldrich Halim (160425078)
- Imanelient Arkan (160425104)
- Ardhie Nurdianto (160425113)

= Struktur Modul

Struktur modul proyek kami dibagi menjadi 8 bagian utama, yakni _Kelola Akun & Akses_, _Pelacak Dokumen Hukum_, _Kelola Konten Hukum_, _Forum Diskusi Kasus_, _Kelola Profil_, _Kelola Repositori_, _Glosarium Latin_, dan _Asisten Riset AI_.

#figure(
  image("module/00_sipaka.svg", width: 100%),
  caption: [Struktur modul utama SIPAKA.],
)

Modul-modul tersebut disusun berdasarkan kategori konten yang dikelola dan menggambarkan proses-proses pada aplikasi SIPAKA secara umum dan dari segi sistem.
Peran dari masing-masing modul dijelaskan di bagian berikutnya.

Untuk membantu pembacaan struktur modul di bawah, kami menetapkan beberapa istilah dan penanda visual.
_Modul_ merujuk pada modul utama, yakni 8 bagian yang berada di paling atas (level satu).
_Submodul_ merupakan turunan dari modul dan submodul yang lebih tinggi darinya.
Berikut merupakan keterangan dari tanda visual pada setiap elemen yang digunakan:

- Kotak dengan warna _background_ *selain putih* dan _outline_ *selain abu-abu* melambangkan deklarasi modul/submodul yang digunakan oleh modul/submodul lain.
- Kotak dengan warna _background_ *putih* dan _outline_ *selain abu-abu* melambangkan dependensi terhadap modul/submodul lain yang memiliki warna tersebut.
- Kotak dengan warna _background_ *putih* dan _outline_ *abu-abu* melambangkan deklarasi modul/submodul biasa.

#page(flipped: true)[
  == Kelola Akun & Akses

  Modul _Kelola Akun & Akses_ mengatur autentikasi dan otorisasi pengguna aplikasi.
  Modul ini terdiri dari 5 submodul utama, yakni _Daftar Akun_, _Masuk ke Akun_, _Keluar dari Akun_, _Otorisasi Akses_, dan _Kelola Peran Pengguna_:

  - Ketiga submodul pertama mencakupi pembuatan akun, proses autentikasi, dan pengelolaan sesi pengguna.
  - Submodul _Otorisasi Akses_ melakukan validasi terhadap sesi serta peran pengguna sebelum mengakses konten tertentu.
  - Submodul _Kelola Peran_ Pengguna melakukan modifikasi terhadap peran pengguna.

  Submodul _Otorisasi Akses_ akan sering digunakan di modul lain karena fungsinya sebagai _middleware_.
  Contoh, panel forum diskusi dan repositori membutuhkan pengguna untuk memiliki sesi yang valid (_logged in_).

  #figure(
    image("module/01_kelola_akun_akses.svg", width: 100%),
    caption: [Struktur modul Kelola Akun & Akses.],
  )

  #pagebreak(weak: true)
  == Pelacak Dokumen Hukum

  Modul _Pelacak Dokumen Hukum_ berfungsi untuk membantu pengguna mencari, membaca, dan melacak perubahan dokumen undang-undang.
  Modul ini terdiri dari 5 submodul utama, yakni _Cari Undang-Undang_, _Lihat Detail Undang-Undang_, _Baca Teks Undang-Undang_, _Lacak Amandemen_, dan _Anotasi Teks Undang-Undang_:

  - Submodul _Cari Undang-Undang_ menangani pencarian dokumen undang-undang berdasarkan kueri, filter, dan urutan hasil pencarian.
  - Submodul _Lihat Detail Undang-Undang_ menampilkan metadata, status keberlakuan, serta menyediakan akses untuk mengunduh dokumen PDF asli.
  - Submodul _Baca Teks Undang-Undang_ menampilkan teks konsolidasi, menyediakan navigasi struktur dokumen, serta mendeteksi dan menampilkan istilah Latin.
  - Submodul _Lacak Amandemen_ menampilkan linimasa amandemen, menandai perubahan teks, membandingkan versi pasal, serta memvisualisasikan relasi antarundang-undang.
  - Submodul _Anotasi Teks Undang-Undang_ mengelola anotasi pada teks undang-undang, termasuk pembuatan, pengubahan, penghapusan, dan pemberian penanda pasal.

  #figure(
    image("module/02_pelacak_dokumen_hukum.svg", width: 100%),
    caption: [Struktur modul Pelacak Dokumen Hukum.],
  )

  #pagebreak(weak: true)
  == Kelola Konten Hukum

  Modul _Kelola Konten Hukum_ berfungsi untuk mengelola dokumen undang-undang beserta informasi dan riwayat perubahannya.
  Modul ini terdiri dari 4 submodul utama, yakni _Impor Dokumen UU_, _Daftarkan Amandemen_, _Ubah Metadata UU_, dan _Hapus Dokumen UU_:

  - Submodul _Impor Dokumen UU_ menangani penguraian PDF, ekstraksi struktur dokumen, validasi metadata, dan penerbitan dokumen undang-undang.
  - Submodul _Daftarkan Amandemen_ mengelola pendaftaran perubahan undang-undang, mulai dari penautan undang-undang pengubah hingga penyusunan teks konsolidasi dan pembaruan status keberlakuan.
  - Submodul _Ubah Metadata UU_ melakukan perubahan terhadap metadata dokumen undang-undang.
  - Submodul _Hapus Dokumen UU_ menangani penghapusan dokumen undang-undang dari sistem.

  #figure(
    image("module/03_kelola_konten_hukum.svg", width: 80%),
    caption: [Struktur modul Kelola Konten Hukum.],
  )

  #pagebreak(weak: true)
  == Forum Diskusi Kasus

  Modul _Forum Diskusi Kasus_ menyediakan ruang bagi pengguna untuk berdiskusi, berbagi analisis, dan memverifikasi argumen hukum.
  Modul ini terdiri dari 8 submodul utama, yakni _Jelajahi Diskusi_, _Buat Thread Diskusi_, _Lihat Thread Diskusi_, _Kirim Komentar_, _Upvote Komentar_, _Verifikasi Argumen_, dan _Moderasi Konten_:

  - Submodul _Jelajahi Diskusi_ menampilkan daftar diskusi berdasarkan kategori hukum yang dipilih.
  - Submodul _Buat Thread Diskusi_ menangani pembuatan thread diskusi, termasuk validasi isi, pemilihan tipe thread, penetapan kategori hukum, dan penautan rujukan undang-undang.
  - Submodul _Lihat Thread Diskusi_ menampilkan isi thread, mengurutkan komentar, menampilkan lencana verifikasi, serta mendeteksi istilah Latin.
  - Submodul _Kirim Komentar_ menangani pengiriman komentar dengan melakukan validasi terhadap isi komentar.
  - Submodul _Upvote Komentar_ mengelola status upvote pada komentar.
  - Submodul _Verifikasi Argumen_ melakukan peninjauan dan penandaan terhadap argumen hukum yang telah diverifikasi, serta memberikan lencana verifikasi.
  - Submodul _Moderasi Konten_ menangani pelaporan, peninjauan, dan penghapusan konten yang dilaporkan.

  #figure(
    image("module/04_forum_diskusi_kasus.svg", width: 100%),
    caption: [Struktur modul Forum Diskusi Kasus.],
  )

  #pagebreak(weak: true)
  == Kelola Profil

  Modul _Kelola Profil_ mengatur informasi profil dan reputasi pengguna dalam aplikasi.
  Modul ini terdiri dari 3 submodul utama, yakni _Lihat Profil_, _Ubah Profil_, dan _Kelola Reputasi_:

  - Submodul _Lihat Profil_ menampilkan informasi reputasi pengguna, lencana yang diperoleh, serta riwayat aktivitas dalam forum diskusi.
  - Submodul _Ubah Profil_ menangani perubahan informasi profil pengguna.
  - Submodul _Kelola Reputasi_ mengelola pemberian poin reputasi berdasarkan aktivitas pengguna serta mengevaluasi kelayakan pengguna untuk memperoleh lencana prestasi.

  #figure(
    image("module/05_kelola_profil.svg", width: 73%),
    caption: [Struktur modul Kelola Profil.],
  )

  #pagebreak(weak: true)
  == Kelola Repositori

  Modul _Kelola Repositori_ berfungsi untuk mengelola kumpulan studi kasus dan analisis hukum yang disimpan dalam aplikasi.
  Modul ini terdiri dari 5 submodul utama, yakni _Tambah Entri Repositori_, _Jelajahi Repositori_, _Ubah Entri Repositori_, _Hapus Entri Repositori_, dan _Atur Visibilitas Entri_:

  - Submodul _Tambah Entri Repositori_ menangani penambahan entri baru berupa studi kasus, catatan pasal, dan analisis hukum.
  - Submodul _Jelajahi Repositori_ menampilkan entri repositori berdasarkan filter yang diterapkan.
  - Submodul _Ubah Entri Repositori_ menangani perubahan informasi pada entri repositori.
  - Submodul _Hapus Entri Repositori_ menangani penghapusan entri repositori.
  - Submodul _Atur Visibilitas Entri_ mengatur tingkat visibilitas entri repositori.

  #figure(
    image("module/06_kelola_repositori.svg", width: 100%),
    caption: [Struktur modul Kelola Repositori.],
  )

  #pagebreak(weak: true)
  == Glosarium Latin

  Modul _Glosarium Latin_ berfungsi untuk membantu pengguna memahami istilah-istilah Latin yang ditemukan dalam dokumen hukum maupun diskusi.
  Modul ini terdiri dari 3 submodul utama, yakni _Deteksi Istilah Latin_, _Tampilkan Popup Istilah_, dan _Kelola Glosarium_:

  - Submodul _Deteksi Istilah Latin_ memindai teks untuk menemukan istilah yang terdaftar dalam glosarium dan memberikan penanda pada istilah tersebut.
  - Submodul _Tampilkan Popup Istilah_ mencari definisi istilah Latin dan menyusunnya dalam bentuk popup agar dapat ditampilkan kepada pengguna.
  - Submodul _Kelola Glosarium_ menangani penambahan, pengubahan, dan penghapusan istilah dalam glosarium.

  #figure(
    image("module/07_glosarium_latin.svg", width: 100%),
    caption: [Struktur modul Glosarium Latin.],
  )

  #pagebreak(weak: true)
  == Asisten Riset AI

  Modul _Asisten Riset AI_ menyediakan fitur berbasis kecerdasan buatan untuk membantu pengguna melakukan pencarian dan analisis informasi hukum.
  Modul ini terdiri dari 5 submodul utama, yakni _Tangani Permintaan AI_, _Jelaskan Undang-Undang_, _Cari dengan AI_, _Temukan Kasus Serupa_, dan _Laporkan Jawaban AI Keliru_:

  - Submodul _Tangani Permintaan AI_ mengelola pemrosesan permintaan pengguna, termasuk pemeriksaan kuota penggunaan, pengambilan respons dari cache, penyusunan prompt konteks, penyimpanan respons ke cache, dan penyertaan disclaimer AI.
  - Submodul _Jelaskan Undang-Undang_ membantu pengguna memahami makna pasal dan memperoleh ringkasan linimasa amandemen.
  - Submodul _Cari dengan AI_ menangani pencarian berbasis kecerdasan buatan dengan menafsirkan kueri pengguna, mengurutkan hasil, dan menerapkan filter pencarian.
  - Submodul _Temukan Kasus Serupa_ mencari kasus yang memiliki kemiripan berdasarkan fakta kasus, menampilkan kasus paralel, serta menyajikan riwayat penanganan kasus.
  - Submodul _Laporkan Jawaban AI Keliru_ menyediakan mekanisme pelaporan kesalahan jawaban AI agar jawaban tersebut dapat ditandai untuk ditinjau.

  #figure(
    image("module/08_asisten_riset_ai.svg", width: 100%),
    caption: [Struktur modul Asisten Riset AI.],
  )
]

#pagebreak()

#page(flipped: true)[
  #set figure(gap: 0em)

  = _Business Process Model and Notation_ (BPMN)

  Setiap proses pada bagian ini digambarkan dengan diagram BPMN yang disertai deskripsi alurnya.
  Sebagian besar proses diawali dengan pemanggilan proses _Otorisasi Akses_.
  Jika otorisasi gagal, proses langsung berakhir dengan penolakan akses, sehingga kasus tersebut tidak diulang pada setiap deskripsi, kecuali pada proses yang penolakannya memiliki kekhususan tersendiri.
  Subproses yang dipanggil oleh proses lain, seperti _Otorisasi Akses_, _Kelola Reputasi_, dan _Tangani Permintaan AI_, digambarkan sebagai proses tanpa _external pool_.

  == Kelola Akun & Akses

  === Daftarkan Akun

  Proses ini dimulai ketika calon pengguna mengirimkan data registrasi.
  Sistem memeriksa apakah data tersebut valid dan belum terdaftar pada data akun pengguna.
  Jika valid, sistem membuat akun pengguna, memanggil proses _Kelola Peran Pengguna_ untuk menetapkan peran awal akun baru, lalu mengirimkan konfirmasi bahwa akun berhasil dibuat.
  Jika tidak valid, sistem menampilkan pesan kesalahan validasi dan menunggu data registrasi yang diperbaiki, kemudian mengulangi proses validasi.

  #figure(
    image("bpmn/01_kelola_akun_akses/01_daftarkan_akun.svg"),
    caption: [Alur BPMN untuk proses _Daftarkan Akun_.],
  )

  #pagebreak(weak: true)
  === Masuk

  Proses ini dimulai ketika pengguna mengirimkan kredensial.
  Sistem memverifikasi kredensial tersebut terhadap data akun pengguna.
  Jika benar, sistem membuat sesi dan mengarahkan pengguna ke beranda.
  Jika salah, sistem menampilkan pesan kredensial salah, lalu memeriksa jumlah percobaan.
  Selama jumlah percobaan masih di bawah batas, pengguna dapat mengirimkan kredensial ulang untuk diverifikasi kembali.
  Jika batas telah tercapai, _login_ ditolak sementara dan akun dikunci untuk sementara waktu.

  #figure(
    image("bpmn/01_kelola_akun_akses/02_masuk.svg", width: 82%),
    caption: [Alur BPMN untuk proses _Masuk_.],
  )

  #pagebreak(weak: true)
  === Keluar

  Proses ini dimulai ketika sistem menerima permintaan keluar dari pengguna.
  Jika sesi masih aktif, sistem mengakhiri sesi tersebut.
  Setelah itu, baik sesi masih aktif maupun tidak, sistem menghapus token sesi di perangkat pengguna, mengarahkan pengguna ke halaman masuk, dan menyatakan bahwa pengguna telah keluar dari SIPAKA.

  #figure(
    image("bpmn/01_kelola_akun_akses/03_keluar.svg"),
    caption: [Alur BPMN untuk proses _Keluar_.],
  )

  #pagebreak(weak: true)
  === Otorisasi Akses

  Proses ini merupakan proses pendukung yang berfungsi sebagai _middleware_ dan dipanggil oleh hampir semua proses lain.
  Pertama, sistem memvalidasi token sesi terhadap data sesi.
  Jika token tidak valid atau sudah kedaluwarsa, akses ditolak karena sesi tidak valid.
  Jika token valid, sistem memeriksa izin peran pengguna terhadap fungsi yang diminta.

  Peran yang berhak mendapatkan akses yang diizinkan, sedangkan peran yang tidak berhak ditolak karena izin tidak cukup.
  Dengan demikian, proses ini memiliki tiga kemungkinan hasil, yakni akses diizinkan, ditolak karena sesi tidak valid, atau ditolak karena izin tidak cukup.

  #figure(
    image("bpmn/01_kelola_akun_akses/04_otorisasi_akses.svg"),
    caption: [Alur BPMN untuk proses _Otorisasi Akses_.],
  )

  #pagebreak(weak: true)
  === Kelola Peran Pengguna

  Proses ini dimulai ketika admin mengajukan perubahan peran pengguna.
  Setelah otorisasi berhasil, sistem memeriksa aksi yang diminta, yakni menetapkan atau mencabut peran pengguna, dan mencatat perubahannya pada data peran pengguna.
  Setelah peran diubah, sistem memperbarui hak akses pada sesi aktif pengguna yang bersangkutan agar perubahan berlaku segera, lalu mengirimkan konfirmasi perubahan peran kepada admin.

  #figure(
    image("bpmn/01_kelola_akun_akses/05_kelola_peran_pengguna.svg", width: 93%),
    caption: [Alur BPMN untuk proses _Kelola Peran Pengguna_.],
  )

  #pagebreak(weak: true)
  == Pelacak Dokumen Hukum

  === Cari Undang-Undang

  Proses ini dimulai ketika pengguna mengirimkan kueri dan parameter pencarian.
  Sistem mengurai kueri, menerapkan filter pencarian pada data undang-undang, dan mengurutkan hasilnya.
  Jika terdapat hasil yang cocok, sistem menampilkan daftar hasil pencarian dan proses selesai.
  Jika tidak ada, sistem menampilkan pesan hasil tidak ditemukan, lalu menunggu tindakan pengguna.
  Pengguna dapat mengubah kueri sehingga proses kembali ke tahap penguraian kueri, atau menutup pencarian sehingga proses berakhir tanpa hasil.

  #figure(
    image("bpmn/02_pelacak_dokumen_hukum/06_cari_undang_undang.svg"),
    caption: [Alur BPMN untuk proses _Cari Undang-Undang_.],
  )

  #pagebreak(weak: true)
  === Lihat Detail Undang-Undang

  Proses ini dimulai ketika pengguna meminta detail sebuah undang-undang.
  Setelah otorisasi berhasil, sistem menampilkan metadata undang-undang dan status keberlakuannya secara paralel.
  Setelah kedua informasi tersebut tampil, sistem menunggu tindakan pengguna.
  Jika pengguna meminta unduhan, sistem mengirimkan berkas PDF asli.
  Jika pengguna menutup halaman detail, proses selesai.

  #figure(
    image("bpmn/02_pelacak_dokumen_hukum/07_lihat_detail_undang_undang.svg"),
    caption: [Alur BPMN untuk proses _Lihat Detail Undang-Undang_.],
  )

  #pagebreak(weak: true)
  === Baca Teks Undang-Undang

  Proses ini dimulai ketika pengguna membuka teks sebuah undang-undang.
  Setelah otorisasi berhasil, sistem menampilkan teks konsolidasi, kemudian menjalankan tiga proses secara paralel:

  - Deteksi istilah Latin melalui proses _Deteksi Istilah Latin_.
  - Penampilan anotasi pasal melalui proses _Anotasi Teks Undang-Undang_.
  - Navigasi struktur dokumen, yakni menampilkan panel bab dan pasal.

  Setelah ketiganya selesai, sistem menunggu interaksi pengguna secara berulang.
  Jika pengguna mengklik istilah Latin, sistem memanggil proses _Tampilkan Popup Istilah_.
  Jika pengguna mengklik rujukan pasal, sistem menautkan rujukan antarpasal.
  Proses selesai ketika pengguna menutup teks undang-undang.

  #figure(
    image("bpmn/02_pelacak_dokumen_hukum/08_baca_teks_undang_undang.svg", width: 90%),
    caption: [Alur BPMN untuk proses _Baca Teks Undang-Undang_.],
  )

  #pagebreak(weak: true)
  === Lacak Amandemen

  Proses ini merupakan proses dengan alur paling kompleks pada modul ini.
  Setelah otorisasi berhasil, sistem menyiapkan dua tampilan secara paralel.
  Tampilan pertama adalah linimasa amandemen yang mengelompokkan amandemen per tahun.
  Tampilan kedua adalah penandaan warna perubahan pada teks, yakni menandai teks yang dihapus serta teks yang disisipkan atau direvisi.
  Setelah kedua tampilan siap, sistem menunggu aksi pengguna dan dapat melayani aksi berikut secara berulang:

  - Pengguna memilih tahun pada linimasa, lalu sistem menampilkan teks undang-undang versi tahun tersebut.
  - Pengguna mengklik teks berwarna, lalu sistem menampilkan _sidebar_ detail perubahan. Sistem mengambil riwayat perubahan, menampilkan sumber undang-undang pengubah melalui proses _Lihat Detail Undang-Undang_, dan membandingkan versi pasal dengan menghitung selisih teks lalu menampilkannya secara berdampingan.
  - Pengguna membuka graf relasi, lalu sistem membangun dan menampilkan graf yang memvisualisasikan relasi antarundang-undang.
  - Pengguna menutup mode lacak, sehingga proses selesai.

  #figure(
    image("bpmn/02_pelacak_dokumen_hukum/09_lacak_amandemen.svg"),
    caption: [Alur BPMN untuk proses _Lacak Amandemen_.],
  )

  #pagebreak(weak: true)
  === Anotasi Teks Undang-Undang

  Proses ini dimulai ketika sistem menerima pasal beserta aksi anotasi yang diminta pengguna.
  Setelah otorisasi berhasil, sistem melayani salah satu dari lima aksi berikut:

  - Lihat catatan: sistem menampilkan anotasi pada pasal tersebut.
  - Buat catatan: sistem menerima isi catatan baru, lalu membuat anotasi.
  - Ubah catatan: sistem menerima isi catatan yang diubah, lalu memperbarui anotasi.
  - Beri penanda pasal: sistem menambahkan penanda pada pasal.
  - Hapus catatan: sistem meminta konfirmasi penghapusan terlebih dahulu. Jika pengguna mengonfirmasi, anotasi dihapus. Jika pengguna membatalkan, penghapusan tidak dilakukan.

  Seluruh aksi selain pembatalan penghapusan berakhir dengan konfirmasi bahwa anotasi telah diproses.

  #figure(
    image("bpmn/02_pelacak_dokumen_hukum/10_anotasi_teks_undang_undang.svg", width: 93%),
    caption: [Alur BPMN untuk proses _Anotasi Teks Undang-Undang_.],
  )
  
  #pagebreak(weak: true)
  == Kelola Konten Hukum

  === Impor Dokumen UU

  Proses ini dimulai ketika admin mengunggah berkas PDF undang-undang.
  Setelah otorisasi berhasil, sistem menguraikan PDF tersebut.
  Jika PDF tidak dapat dibaca, sistem mengirimkan pesan PDF tidak terbaca dan menunggu tindakan admin, yakni mengunggah ulang PDF sehingga proses penguraian diulang, atau membatalkan impor.
  Jika PDF terbaca, sistem mengekstrak struktur dokumen, lalu memvalidasi metadata undang-undang.

  Jika metadata valid dan lengkap, sistem menerbitkan dokumen undang-undang sehingga tersedia bagi pengguna dan mengirimkan konfirmasi publikasi kepada admin.
  Jika tidak, sistem mengirimkan daftar kesalahan metadata, menerima metadata yang diperbaiki oleh admin, dan memvalidasinya kembali.

  #figure(
    image("bpmn/03_kelola_konten_hukum/11_impor_dokumen_uu.svg", width: 95%),
    caption: [Alur BPMN untuk proses _Impor Dokumen UU_.],
  )

  #pagebreak(weak: true)
  === Daftarkan Amandemen

  Proses ini dimulai ketika admin menyerahkan undang-undang induk dan undang-undang pengubahnya.
  Setelah otorisasi berhasil, sistem menautkan undang-undang pengubah ke undang-undang induk, lalu mengidentifikasi ketentuan baru.

  Identifikasi dilakukan dengan menghitung selisih teks, memakai langkah yang sama dengan proses _Lacak Amandemen_, kemudian mengelompokkan ketentuan menjadi ditambah, diubah, atau dicabut.
  Jika tidak ada ketentuan yang berubah, proses berakhir dengan pemberitahuan bahwa tidak ada perubahan untuk didaftarkan.
  Jika ada, sistem menyusun teks konsolidasi dan mengirimkan hasilnya kepada admin untuk ditinjau.

  Admin dapat mengoreksi ketentuan, sehingga sistem menyusun ulang teks konsolidasi, atau menyetujui hasil konsolidasi.
  Setelah disetujui, sistem memperbarui status keberlakuan undang-undang dan mengirimkan konfirmasi bahwa amandemen telah terdaftar.

  #figure(
    image("bpmn/03_kelola_konten_hukum/12_daftarkan_amandemen.svg"),
    caption: [Alur BPMN untuk proses _Daftarkan Amandemen_.],
  )

  #pagebreak(weak: true)
  === Ubah Metadata UU

  Proses ini dimulai ketika admin mengirimkan perubahan metadata undang-undang.
  Setelah otorisasi berhasil, sistem memvalidasi perubahan tersebut.
  Jika valid, sistem menyimpan perubahan, mencatatnya pada riwayat perubahan, dan mengirimkan konfirmasi bahwa metadata telah diperbarui.
  Jika tidak valid, sistem mengirimkan daftar kesalahan metadata, menerima metadata yang diperbaiki oleh admin, dan memvalidasinya kembali.

  #figure(
    image("bpmn/03_kelola_konten_hukum/13_ubah_metadata_uu.svg", width: 97%),
    caption: [Alur BPMN untuk proses _Ubah Metadata UU_.],
  )

  #pagebreak(weak: true)
  === Hapus Dokumen UU

  Proses ini dimulai ketika admin meminta penghapusan sebuah undang-undang.
  Setelah otorisasi berhasil, sistem memeriksa keterkaitan dokumen tersebut dengan data lain, yakni anotasi dan _thread_ diskusi, lalu meminta konfirmasi penghapusan kepada admin.
  Jika admin mengonfirmasi, sistem menghapus dokumen undang-undang, memperbarui relasi undang-undang yang terkait pada riwayat perubahan, dan mengirimkan konfirmasi bahwa dokumen telah dihapus.
  Jika admin membatalkan, penghapusan tidak dilakukan.

  #figure(
    image("bpmn/03_kelola_konten_hukum/14_hapus_dokumen_uu.svg", width: 97%),
    caption: [Alur BPMN untuk proses _Hapus Dokumen UU_.],
  )

  #pagebreak(weak: true)
  == Forum Diskusi Kasus

  === Jelajahi Diskusi

  Proses ini dimulai ketika pengguna memilih kategori hukum.
  Setelah otorisasi berhasil, sistem menyaring _thread_ diskusi berdasarkan kategori tersebut.
  Jika terdapat diskusi, sistem menampilkan daftar diskusi.
  Jika tidak ada, sistem menampilkan pesan bahwa belum ada diskusi pada kategori tersebut.

  #figure(
    image("bpmn/04_forum_diskusi_kasus/15_jelajahi_diskusi.svg", width: 97%),
    caption: [Alur BPMN untuk proses _Jelajahi Diskusi_.],
  )

  #pagebreak(weak: true)
  === Buat _Thread_ Diskusi

  Proses ini dimulai ketika pengguna mengirimkan judul dan isi _thread_.
  Setelah otorisasi berhasil, sistem memilih tipe _thread_ dan menetapkan kategori hukum.
  Jika pengguna ingin menautkan undang-undang, sistem memanggil proses _Cari Undang-Undang_ dan menautkan rujukan undang-undang yang dipilih ke _thread_.

  Selanjutnya, sistem memvalidasi isi _thread_.
  Jika valid, sistem menerbitkan _thread_, memanggil proses _Kelola Reputasi_ untuk memberikan poin reputasi kepada penulis, dan mengirimkan konfirmasi bahwa _thread_ telah terbit.
  Jika tidak valid, sistem mengirimkan pesan kesalahan isi _thread_ dan menunggu isi yang diperbaiki, lalu mengulangi validasi.

  #figure(
    image("bpmn/04_forum_diskusi_kasus/16_buat_thread_diskusi.svg"),
    caption: [Alur BPMN untuk proses _Buat _Thread_ Diskusi_.],
  )

  #pagebreak(weak: true)
  === Lihat _Thread_ Diskusi

  Proses ini dimulai ketika pengguna membuka sebuah _thread_.
  Setelah otorisasi berhasil, sistem menampilkan isi _thread_, kemudian menjalankan tiga proses secara paralel, yakni mengurutkan komentar, menampilkan lencana verifikasi, dan mendeteksi istilah Latin melalui proses _Deteksi Istilah Latin_.
  Setelah ketiganya selesai, sistem menunggu interaksi pengguna secara berulang.
  Setiap kali pengguna mengklik istilah Latin, sistem memanggil proses _Tampilkan Popup Istilah_.
  Proses selesai ketika pengguna menutup _thread_.

  #figure(
    image("bpmn/04_forum_diskusi_kasus/17_lihat_thread_diskusi.svg"),
    caption: [Alur BPMN untuk proses _Lihat _Thread_ Diskusi_.],
  )

  #pagebreak(weak: true)
  === Kirim Komentar

  Proses ini dimulai ketika pengguna mengirimkan isi komentar.
  Setelah otorisasi berhasil, sistem memvalidasi isi komentar.
  Jika valid, sistem menyimpan komentar ke _thread_, memanggil proses _Kelola Reputasi_ untuk memberikan poin reputasi kepada penulis, dan mengirimkan konfirmasi bahwa komentar telah tampil.
  Jika tidak valid, sistem mengirimkan pesan kesalahan komentar dan menunggu komentar yang diperbaiki, lalu mengulangi validasi.

  #figure(
    image("bpmn/04_forum_diskusi_kasus/18_kirim_komentar.svg", width: 97%),
    caption: [Alur BPMN untuk proses _Kirim Komentar_.],
  )

  #pagebreak(weak: true)
  === Upvote Komentar

  Proses ini dimulai ketika pengguna mengirimkan permintaan _upvote_ pada sebuah komentar.
  Setelah otorisasi berhasil, sistem memeriksa apakah komentar tersebut milik pengguna sendiri.
  Jika ya, _upvote_ ditolak.
  Jika bukan, sistem mengalihkan (_toggle_) status _upvote_ pada komentar.
  Apabila yang terjadi adalah penambahan _upvote_, sistem memanggil proses _Kelola Reputasi_ untuk memberikan poin reputasi kepada penulis komentar, lalu mengirimkan status _upvote_ yang diperbarui.
  Apabila yang terjadi adalah pencabutan _upvote_, sistem hanya mengirimkan status bahwa _upvote_ dicabut tanpa pemberian poin.

  #figure(
    image("bpmn/04_forum_diskusi_kasus/19_upvote_komentar.svg"),
    caption: [Alur BPMN untuk proses _Upvote Komentar_.],
  )

  #pagebreak(weak: true)
  === Verifikasi Argumen

  Proses ini dimulai ketika Dosen/Ahli memilih sebuah argumen untuk diverifikasi.
  Pada proses ini, otorisasi hanya mengizinkan pengguna dengan peran dosen atau ahli.
  Setelah otorisasi berhasil, sistem mengirimkan argumen kepada Dosen/Ahli untuk ditinjau, lalu menerima keputusan verifikasi.

  Jika argumen dinilai sesuai hukum, sistem menandai argumen tersebut sebagai terverifikasi, melampirkan lencana verifikasi, memanggil proses _Kelola Reputasi_ untuk memberikan poin reputasi kepada penulis argumen, dan mengirimkan konfirmasi verifikasi.
  Jika dinilai tidak sesuai, sistem mengirimkan pemberitahuan bahwa argumen tidak diverifikasi.

  #figure(
    image("bpmn/04_forum_diskusi_kasus/20_verifikasi_argumen.svg"),
    caption: [Alur BPMN untuk proses _Verifikasi Argumen_.],
  )

  #pagebreak(weak: true)
  === Moderasi Konten

  Proses ini dimulai ketika pengguna melaporkan konten yang bermasalah.
  Setelah otorisasi berhasil, sistem mencatat laporan konten, lalu mengirimkan konten yang dilaporkan kepada admin untuk ditinjau.
  Setelah menerima keputusan moderator, sistem melakukan otorisasi sekali lagi sebelum menilai apakah konten melanggar aturan.
  Jika konten dinyatakan melanggar aturan, sistem menghapus konten tersebut.
  Jika tidak, sistem menutup laporan tanpa tindakan.
  Pada kedua kasus, sistem mengirimkan hasil tindak lanjut laporan kepada pengguna pelapor.

  #figure(
    image("bpmn/04_forum_diskusi_kasus/21_moderasi_konten.svg"),
    caption: [Alur BPMN untuk proses _Moderasi Konten_.],
  )

  #pagebreak(weak: true)
  == Kelola Profil

  === Lihat Profil

  Proses ini dimulai ketika pengguna membuka sebuah profil.
  Setelah otorisasi berhasil, sistem menampilkan tiga bagian secara paralel, yakni poin reputasi, lencana, dan riwayat aktivitas.
  Riwayat aktivitas disusun dengan memakai langkah yang sama dengan proses _Jelajahi Diskusi_, yaitu menampilkan daftar diskusi yang disaring menurut penulis, lalu menyusun riwayat _thread_ dan komentar pengguna.
  Setelah ketiga bagian selesai, proses berakhir dengan profil yang telah ditampilkan.

  #figure(
    image("bpmn/05_kelola_profil/22_lihat_profil.svg", width: 92%),
    caption: [Alur BPMN untuk proses _Lihat Profil_.],
  )

  #pagebreak(weak: true)
  === Ubah Profil

  Proses ini dimulai ketika pengguna mengirimkan data profil baru.
  Setelah otorisasi berhasil, sistem memvalidasi data tersebut.
  Jika valid, sistem menyimpan perubahan profil dan mengirimkan konfirmasi bahwa profil telah diperbarui.
  Jika tidak valid, sistem mengirimkan pesan kesalahan profil dan menunggu data profil yang diperbaiki, lalu mengulangi validasi.

  #figure(
    image("bpmn/05_kelola_profil/23_ubah_profil.svg"),
    caption: [Alur BPMN untuk proses _Ubah Profil_.],
  )

  #pagebreak(weak: true)
  === Kelola Reputasi

  Proses ini merupakan proses internal yang tidak dijalankan langsung oleh pengguna, melainkan dipanggil oleh proses lain setiap terjadi aktivitas berpoin, yakni pembuatan _thread_, pengiriman komentar, _upvote_, dan verifikasi argumen.
  Sistem menghitung nilai poin aktivitas, menambahkannya ke total reputasi penulis, lalu mengevaluasi kelayakan penulis untuk memperoleh lencana.
  Jika memenuhi syarat lencana baru, sistem memberikan lencana prestasi.
  Jika tidak, reputasi tetap diperbarui tanpa lencana baru.

  #figure(
    image("bpmn/05_kelola_profil/24_kelola_reputasi.svg"),
    caption: [Alur BPMN untuk proses _Kelola Reputasi_.],
  )

  #pagebreak(weak: true)
  == Kelola Repositori

  === Tambah Entri Repositori

  Proses ini dimulai ketika pengguna mengirimkan data entri.
  Setelah otorisasi berhasil, sistem membuat entri studi kasus.
  Pengguna dapat melampirkan catatan pasal, yang diambil dari anotasi pasal melalui proses _Anotasi Teks Undang-Undang_, dan dapat melampirkan analisis hukum.
  Kedua lampiran tersebut bersifat opsional.
  Setelah itu, sistem menyimpan entri ke repositori dan mengirimkan konfirmasi bahwa entri telah tersimpan.

  #figure(
    image("bpmn/06_kelola_repositori/25_tambah_entri_repositori.svg"),
    caption: [Alur BPMN untuk proses _Tambah Entri Repositori_.],
  )

  #pagebreak(weak: true)
  === Jelajahi Repositori

  Proses ini dimulai ketika pengguna mengirimkan filter dan kata kunci.
  Setelah otorisasi berhasil, sistem menyaring entri repositori.
  Jika terdapat entri yang cocok, sistem menampilkan daftar entri, baik milik pengguna sendiri maupun yang dibagikan kepadanya.
  Jika tidak ada, sistem menampilkan pesan bahwa tidak ada entri.

  #figure(
    image("bpmn/06_kelola_repositori/26_jelajahi_repositori.svg", width: 90%),
    caption: [Alur BPMN untuk proses _Jelajahi Repositori_.],
  )

  #pagebreak(weak: true)
  === Ubah Entri Repositori

  Proses ini dimulai ketika pengguna mengirimkan entri beserta perubahannya.
  Setelah otorisasi berhasil, sistem memeriksa apakah pengguna adalah pemilik entri.
  Jika bukan, perubahan ditolak.
  Jika pemilik, sistem memvalidasi isi entri.
  Jika valid, sistem menyimpan perubahan dan mengirimkan konfirmasi bahwa entri telah diperbarui.
  Jika tidak valid, sistem mengirimkan pesan kesalahan isi entri dan menunggu isi yang diperbaiki, lalu mengulangi validasi.

  #figure(
    image("bpmn/06_kelola_repositori/27_ubah_entri_repositori.svg"),
    caption: [Alur BPMN untuk proses _Ubah Entri Repositori_.],
  )

  #pagebreak(weak: true)
  === Hapus Entri Repositori

  Proses ini dimulai ketika pengguna meminta penghapusan sebuah entri.
  Setelah otorisasi berhasil, sistem memeriksa apakah pengguna adalah pemilik entri.
  Jika bukan, penghapusan ditolak.
  Jika pemilik, sistem meminta konfirmasi penghapusan.
  Jika pengguna mengonfirmasi, sistem menghapus entri dan mengirimkan konfirmasi bahwa entri telah dihapus.
  Jika pengguna membatalkan, penghapusan tidak dilakukan.

  #figure(
    image("bpmn/06_kelola_repositori/28_hapus_entri_repositori.svg"),
    caption: [Alur BPMN untuk proses _Hapus Entri Repositori_.],
  )

  #pagebreak(weak: true)
  === Atur Visibilitas Entri

  Proses ini dimulai ketika pengguna mengirimkan entri beserta pilihan visibilitasnya.
  Setelah otorisasi berhasil, sistem memeriksa apakah pengguna adalah pemilik entri.
  Jika bukan, pengaturan ditolak.
  Jika pemilik, sistem menyimpan pengaturan visibilitas dan mengirimkan konfirmasi bahwa visibilitas entri telah diperbarui.

  #figure(
    image("bpmn/06_kelola_repositori/29_atur_visibilitas_entri.svg"),
    caption: [Alur BPMN untuk proses _Atur Visibilitas Entri_.],
  )
  
  #pagebreak(weak: true)
  == Glosarium Latin

  === Deteksi Istilah Latin

  Proses ini berjalan secara otomatis setiap kali teks undang-undang atau _thread_ siap ditampilkan, sehingga tidak memerlukan otorisasi tersendiri.
  Sistem memindai teks untuk mencari istilah yang terdaftar dalam glosarium.
  Jika ditemukan, sistem menyorot istilah tersebut sehingga dapat diklik pengguna.
  Jika tidak, teks ditampilkan tanpa penyorotan.

  #figure(
    image("bpmn/07_glosarium_latin/30_deteksi_istilah_latin.svg"),
    caption: [Alur BPMN untuk proses _Deteksi Istilah Latin_.],
  )

  #pagebreak(weak: true)
  === Tampilkan Popup Istilah

  Proses ini dimulai ketika pengguna mengklik istilah Latin yang telah disorot.
  Sistem mencari definisi istilah tersebut pada glosarium.
  Jika definisi ditemukan, sistem menyusun popup definisi dan mengirimkannya kepada pengguna.
  Jika tidak, sistem menampilkan pesan bahwa definisi belum tersedia.

  #figure(
    image("bpmn/07_glosarium_latin/31_tampilkan_popup_istilah.svg"),
    caption: [Alur BPMN untuk proses _Tampilkan Popup Istilah_.],
  )

  #pagebreak(weak: true)
  === Kelola Glosarium

  Proses ini dimulai ketika admin mengirimkan aksi beserta data istilah glosarium.
  Setelah otorisasi berhasil, sistem melayani tiga aksi:

  - Tambah atau ubah: sistem memvalidasi data istilah, yakni tidak duplikat dan definisi terisi. Jika valid, sistem menambahkan atau mengubah istilah sesuai aksi yang dipilih. Jika tidak valid, sistem mengirimkan pesan kesalahan dan menunggu data yang diperbaiki, lalu mengulangi validasi.
  - Hapus: sistem meminta konfirmasi penghapusan kepada admin. Jika dikonfirmasi, istilah dihapus. Jika dibatalkan, penghapusan tidak dilakukan.

  Setelah istilah ditambahkan, diubah, atau dihapus, sistem mengirimkan konfirmasi bahwa glosarium telah diperbarui.

  #figure(
    image("bpmn/07_glosarium_latin/32_kelola_glosarium.svg"),
    caption: [Alur BPMN untuk proses _Kelola Glosarium_.],
  )
  
  #pagebreak(weak: true)
  == Asisten Riset AI

  === Tangani Permintaan AI

  Proses ini merupakan proses pendukung yang dipanggil oleh fitur AI lain.
  Pertama, sistem memeriksa kuota penggunaan AI.
  Jika kuota habis, permintaan ditolak.
  Jika masih tersedia, sistem mencari respons pada _cache_.
  Jika respons ditemukan, sistem langsung memakainya.
  Jika tidak, sistem menyusun _prompt_ konteks berdasarkan data undang-undang, mengirimkannya ke layanan AI eksternal, dan menunggu respons.

  Jika layanan AI merespons dengan benar, respons disimpan ke _cache_.
  Jika tidak, proses berakhir dengan status gagal karena layanan AI tidak tersedia.
  Baik respons berasal dari _cache_ maupun dari layanan AI, sistem selalu menyertakan _disclaimer_ AI sebelum respons siap ditampilkan.

  #figure(
    image("bpmn/08_asisten_riset_ai/33_tangani_permintaan_ai.svg"),
    caption: [Alur BPMN untuk proses _Tangani Permintaan AI_.],
  )

  #pagebreak(weak: true)
  === Jelaskan Undang-Undang

  Proses ini dimulai ketika pengguna memilih pasal atau linimasa amandemen yang ingin dijelaskan.
  Setelah otorisasi berhasil, sistem memeriksa jenis penjelasan yang diminta.
  Untuk makna pasal, sistem menjelaskan makna pasal berdasarkan data undang-undang.
  Untuk linimasa amandemen, sistem meringkas linimasa dengan mengelompokkan amandemen per tahun dan mengambil riwayat perubahan, memakai langkah yang sama dengan proses _Lacak Amandemen_.

  Kedua jenis penjelasan kemudian diproses melalui proses _Tangani Permintaan AI_.
  Jika berhasil, sistem mengirimkan penjelasan AI dan menunggu tindakan pengguna.
  Pengguna dapat meminta penjelasan disimpan ke repositori, sehingga sistem memanggil proses _Tambah Entri Repositori_, atau menyelesaikan pembacaan.
  Jika respons AI gagal, sistem mengirimkan pesan bahwa penjelasan gagal dibuat.

  #figure(
    image("bpmn/08_asisten_riset_ai/34_jelaskan_undang_undang.svg"),
    caption: [Alur BPMN untuk proses _Jelaskan Undang-Undang_.],
  )

  #pagebreak(weak: true)
  === Cari dengan AI

  Proses ini dimulai ketika pengguna mengirimkan pertanyaan atau kasus dalam bahasa sehari-hari.
  Setelah otorisasi berhasil, sistem menafsirkan kueri pengguna, lalu menerapkan filter pencarian, memakai langkah yang sama dengan proses _Cari Undang-Undang_.
  Selanjutnya, sistem memanggil proses _Tangani Permintaan AI_.
  Jika berhasil, sistem mengurutkan hasil pencarian AI dan mengirimkannya kepada pengguna.
  Jika gagal, sistem mengirimkan pesan bahwa pencarian AI gagal.

  #figure(
    image("bpmn/08_asisten_riset_ai/35_cari_dengan_ai.svg"),
    caption: [Alur BPMN untuk proses _Cari dengan AI_.],
  )

  #pagebreak(weak: true)
  === Temukan Kasus Serupa

  Proses ini dimulai ketika pengguna mengirimkan deskripsi kasus.
  Setelah otorisasi berhasil, sistem mengekstrak fakta kasus, lalu memanggil proses _Tangani Permintaan AI_.
  Jika berhasil, sistem mengambil kasus paralel dari data _thread_ diskusi dan menampilkan kasus serupa beserta riwayat penanganannya.

  Setelah itu, sistem menunggu tindakan pengguna.
  Pengguna dapat meminta hasilnya disimpan ke repositori, sehingga sistem memanggil proses _Tambah Entri Repositori_, atau menyelesaikan pembacaan sehingga studi kasus selesai.
  Jika respons AI gagal, sistem mengirimkan pesan bahwa pencarian kasus serupa gagal.

  #figure(
    image("bpmn/08_asisten_riset_ai/36_temukan_kasus_serupa.svg"),
    caption: [Alur BPMN untuk proses _Temukan Kasus Serupa_.],
  )

  #pagebreak(weak: true)
  === Laporkan Jawaban AI Keliru

  Proses ini dimulai ketika pengguna mengirimkan jawaban AI yang dianggap keliru beserta alasannya.
  Setelah otorisasi berhasil, sistem mengirimkan laporan kesalahan, menandai jawaban untuk ditinjau, dan menonaktifkan respons keliru tersebut dari cache agar tidak digunakan kembali.
  Proses diakhiri dengan konfirmasi kepada pengguna bahwa laporan telah diterima.

  #figure(
    image("bpmn/08_asisten_riset_ai/37_laporkan_jawaban_ai_keliru.svg"),
    caption: [Alur BPMN untuk proses _Laporkan Jawaban AI Keliru_.],
  )
]

#page(flipped: true)[
  = Skenario _Testing_

  Kami meninjau secara statis kebutuhan dan kasus uji SIPAKA, tanpa menjalankan aplikasi dan tanpa memeriksa kode.
  Tinjauan ini bertujuan mencari cakupan yang hilang, hasil yang diharapkan yang salah atau tidak lengkap, skenario pengujian yang ambigu, kondisi batas yang terlewat, dan skenario tambahan.

  == Persyaratan yang Diamati

  #let testing = json("testing.json")

  #figure(
    caption: [Daftar persyaratan yang diamati.],
    table(
      columns: (auto, auto, auto, auto),
      align: (x, y) => {
        if y == 0 or x == 0 or x == 2 { center + horizon } else { left }
      },
      table.header([ID], [Kebutuhan], [Kasus Uji Tercakup], [Catatan Tinjauan]),
      ..testing.persyaratan_yang_diamati.map(row => (
        row.id,
        row.kebutuhan,
        row.kasus_uji_tercakup.join(", "),
        row.catatan_tinjauan,
      ).map(col => eval(col, mode: "markup"))).flatten(),
    ),
  )

  #pagebreak(weak: true)
  == Skenario Uji

  #figure(
    caption: [Daftar skenario uji.],
    table(
      columns: (auto, auto, auto, auto),
      align: (x, y) => {
        if y == 0 or x == 0 { center + horizon } else { left }
      },
      table.header([ID], [Skenario Uji], [Hasil yang Diharapkan], [Penilaian]),
      ..testing.skenario_uji.map(row => (
        row.id,
        row.skenario_uji,
        row.hasil_yang_diharapkan,
        row.penilaian_komentar_penguji,
      ).map(col => eval(col, mode: "markup"))).flatten(),
    ),
  )

  #pagebreak(weak: true)
  == Temuan _Static Review_

  #figure(
    caption: [Temuan _static review_.],
    table(
      columns: (auto, 0.4fr, 0.4fr, 1fr, 1fr),
      align: (x, y) => {
        if y == 0 or x <= 2 { center + horizon } else { left }
      },
      table.header([ID], [Kebutuhan / Kasus Uji Terkait], [Tipe Temuan], [Deskripsi], [Saran Perbaikan]),
      ..testing.temuan_static_review.map(row => (
        row.id,
        row.kebutuhan_kasus_uji_terkait,
        row.tipe_temuan,
        row.deskripsi,
        row.saran_perbaikan,
      ).map(col => eval(col, mode: "markup"))).flatten(),
    ),
  )

  #pagebreak(weak: true)
  == Tambahan Skenario Uji

  #figure(
    caption: [Tambahan skenario uji.],
    table(
      columns: (auto, 0.3fr, 1fr, 1fr),
      align: (x, y) => {
        if y == 0 or x <= 1 { center + horizon } else { left }
      },
      table.header([ID], [Kebutuhan Terkait], [Skenario / Kondisi Uji yang Diusulkan], [Hasil yang Diharapkan]),
      ..testing.tambahan_skenario_uji.map(row => (
        row.id,
        row.kebutuhan_terkait,
        row.skenario_kondisi_uji_yang_diusulkan,
        row.hasil_yang_diharapkan,
      ).map(col => eval(col, mode: "markup"))).flatten(),
    ),
  )

  #pagebreak(weak: true)
  == Hasil Tinjauan dan Rekomendasi

  #figure(
    caption: [Daftar hasil tinjauan.],
    table(
      columns: (0.4fr, 1fr),
      table.header([Tinjauan Pertanyaan], [Kesimpulan dan Catatan]),
      ..testing.hasil_tinjauan.map(row => (
        row.pertanyaan,
        row.kesimpulan_dan_catatan,
      ).map(col => eval(col, mode: "markup"))).flatten(),
    ),
  )

  Berdasarkan hasil tinjauan di atas, proyek disarankan untuk belum memasuki tahap eksekusi karena skenario uji masih perlu direvisi.
  Selain itu, kebutuhan proyek perlu dijelaskan lebih detail karena beberapa nilai belum ditetapkan, seperti batas percobaan _login_, durasi penguncian, syarat lencana prestasi, dan besar kuota AI.
]

== Refleksi

+ *Apa isu terpenting yang berhasil diidentifikasi? Mengapa?*

  Isu terpenting yang ditemukan adalah lima kasus uji yang hasil yang diharapkannya bertentangan dengan kebutuhan pada TC02, TC12, TC13, TC16, dan TC20.
  Dari kelimanya, TC12 dan TC13 paling penting karena menyangkut dokumen UU itu sendiri.
  TC12 mengharapkan status keberlakuan langsung diperbarui, padahal R8 mewajibkan hasil konsolidasi ditinjau dan disetujui admin terlebih dahulu.
  TC13 mengharapkan dokumen UU langsung terhapus, padahal R8 mewajibkan pemeriksaan keterkaitan dengan _thread_ diskusi, anotasi, dan riwayat perubahan UU, serta konfirmasi admin.

  Kasus uji seperti ini menyesatkan karena perilaku yang menyimpang dari kebutuhan dinyatakan benar. Selain itu, cakupan pengujian masih parsial.
  Setiap kebutuhan memiliki minimal satu kasus uji, tetapi banyak alur belum teruji, antara lain masuk dengan kredensial valid (F21), Kelola Peran Pengguna (F02), dan Moderasi Konten (F08).

+ *Bagaimana _static testing_ dapat menekan biaya atau upaya pengembangan perangkat lunak?*

  _Static black-box testing_ memungkinkan tim menemukan cacat logika bisnis, kesalahan pemahaman kebutuhan, dan celah cakupan pengujian sejak fase perancangan sebelum kode ditulis maupun dieksekusi.
  Memperbaiki kesalahan seperti hilangnya tahap persetujuan konsolidasi amandemen atau absennya pengecekan kepemilikan repositori pada dokumen spesifikasi dan _test case_ hanya membutuhkan revisi dokumen dan desain alur, sehingga jauh lebih murah dan cepat dibandingkan harus melakukan _refactoring_ struktur basis data, _endpoint_ REST API, dan antarmuka setelah aplikasi selesai dibangun.

+ *Apa yang dapat diidentifikasi oleh _static testing_ yang mungkin tidak teridentifikasi secara dini oleh pengujian berbasis eksekusi?*

  _Static testing_ dapat mengungkap kesalahan pada hasil yang diharapkan itu sendiri dan kasus uji yang tidak ada.
  Pengujian eksekusi membandingkan perilaku aplikasi dengan hasil yang diharapkan pada kasus uji.
  Jika hasil yang diharapkan keliru, misalnya TC16 atau TC13, aplikasi yang berperilaku sesuai kasus uji tetap lulus meskipun menyimpang dari R8 dan R10.
  Pengujian eksekusi juga hanya menjalankan kasus uji yang ada.
  Alur tanpa kasus uji, seperti Kelola Peran Pengguna, Moderasi Konten, dan Atur Visibilitas Entri tidak ikut diuji, sehingga ketiadaannya tidak terlihat dari hasil eksekusi.

= Desain Prototipe

Kami membuat desain prototipe proyek SIPAKA dalam bentuk _website_ yang dapat diakses melalui tautan berikut: https://sipaka.my.id.
Berikut merupakan beberapa tampilan _user interface_ dari prototipe yang kami buat:

#figure(
  caption: [Tampilan halaman beranda.],
  image("web/beranda.png"),
)

#figure(
  caption: [Tampilan halaman pencarian undang-undang.],
  image("web/cari.png"),
)

#figure(
  caption: [Tampilan halaman pembaca undang-undang.],
  image("web/baca_kosong.png"),
)

#figure(
  caption: [Tampilan halaman pembaca undang-undang dengan pasal perubahan.],
  image("web/baca_diff.png"),
)

#figure(
  caption: [Tampilan halaman _split_-_view_ untuk perubahan pasal.],
  image("web/baca_split_diff.png"),
)

#figure(
  caption: [Tampilan halaman peta silsilah undang-undang.],
  image("web/baca_peta.png"),
)

#figure(
  caption: [Tampilan halaman forum.],
  image("web/forum.png"),
)

#figure(
  caption: [Tampilan halaman _thread_.],
  image("web/forum_thread.png"),
)

#figure(
  caption: [Tampilan halaman daftar glosarium.],
  image("web/glosarium.png"),
)

#figure(
  caption: [Tampilan halaman repositori kasus.],
  image("web/repositori.png"),
)

#figure(
  caption: [Tampilan isi dari sebuah studi kasus.],
  image("web/repositori_kasus.png"),
)

#figure(
  caption: [Tampilan halaman profil.],
  image("web/profil.png"),
)

