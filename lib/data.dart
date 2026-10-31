import 'package:flutter/material.dart';

/// ====== UBAH DATA DIRI ANDA DI SINI ======
class Me {
  static const nama = 'Adam Maulana';
  static const panggilan = 'Adam';
  static const nim = '24021094';
  static const prodi = 'D3 Teknologi Informasi';
  static const kelas = 'TI-3A';
  static const email = 'adam.amma1515@gmail.com';
  static const hp = '0852-6538-4642';
}

class App {
  static const nama = 'Aksara';
  static const versi = 'v1.0.0';
}

final List<Map<String, dynamic>> mk = [
  {'kode': 'TI201', 'nama': 'Pemrograman Mobile', 'sks': 3, 'dosen': 'Hermanto, S.Kom, M.Kom', 'jadwal': 'Senin, 08.00', 'huruf': 'A', 'angka': 90},
  {'kode': 'TI202', 'nama': 'Pemrograman Web', 'sks': 3, 'dosen': 'Bu Sari', 'jadwal': 'Senin, 13.00', 'huruf': 'A-', 'angka': 85},
  {'kode': 'TI203', 'nama': 'Kalkulus', 'sks': 3, 'dosen': 'Pak Budi', 'jadwal': 'Selasa, 08.00', 'huruf': 'B+', 'angka': 78},
  {'kode': 'TI204', 'nama': 'Basis Data', 'sks': 3, 'dosen': 'Bu Rina', 'jadwal': 'Selasa, 10.30', 'huruf': 'A', 'angka': 88},
  {'kode': 'TI205', 'nama': 'Jaringan Komputer', 'sks': 3, 'dosen': 'Pak Dedi', 'jadwal': 'Rabu, 08.00', 'huruf': 'B', 'angka': 75},
  {'kode': 'TI206', 'nama': 'Rekayasa Perangkat Lunak', 'sks': 3, 'dosen': 'Bu Maya', 'jadwal': 'Kamis, 08.00', 'huruf': 'A-', 'angka': 84},
  {'kode': 'TI207', 'nama': 'Statistika', 'sks': 2, 'dosen': 'Pak Hadi', 'jadwal': 'Kamis, 13.00', 'huruf': 'B+', 'angka': 79},
  {'kode': 'TI208', 'nama': 'Bahasa Inggris', 'sks': 2, 'dosen': 'Bu Lina', 'jadwal': 'Jumat, 08.00', 'huruf': 'A', 'angka': 91},
];

int get totalSks => mk.fold(0, (a, m) => a + (m['sks'] as int));

const Map<String, double> bobot = {'A': 4.0, 'A-': 3.7, 'B+': 3.3, 'B': 3.0, 'B-': 2.7, 'C+': 2.3, 'C': 2.0};

double get ips {
  double t = 0;
  for (final m in mk) {
    t += (bobot[m['huruf']] ?? 0) * (m['sks'] as int);
  }
  return t / totalSks;
}

final List<Map<String, dynamic>> buku = [
  {'judul': 'Flutter untuk Pemula', 'penulis': 'Rizki Pratama', 'kategori': 'Mobile', 'tahun': 2024, 'hal': 280, 'desc': 'Panduan langkah demi langkah membangun aplikasi mobile pertama dengan Flutter dan Dart.', 'warna': 0xFF161616},
  {'judul': 'Dasar Pemrograman Web', 'penulis': 'Sinta Dewi', 'kategori': 'Web', 'tahun': 2023, 'hal': 240, 'desc': 'Mengenal HTML, CSS, dan JavaScript dari nol sampai bisa membuat halaman web.', 'warna': 0xFFB8935A},
  {'judul': 'Kalkulus Jilid 1', 'penulis': 'Purcell', 'kategori': 'Matematika', 'tahun': 2019, 'hal': 520, 'desc': 'Buku dasar kalkulus: limit, turunan, dan integral dengan banyak contoh soal.', 'warna': 0xFF3B3B3B},
  {'judul': 'Sistem Basis Data', 'penulis': 'Elmasri', 'kategori': 'Database', 'tahun': 2020, 'hal': 610, 'desc': 'Konsep basis data relasional, perancangan ER, dan bahasa SQL.', 'warna': 0xFF8A6B3F},
  {'judul': 'Jaringan Komputer', 'penulis': 'Andrew Tanenbaum', 'kategori': 'Jaringan', 'tahun': 2018, 'hal': 480, 'desc': 'Pembahasan lapisan jaringan, protokol, dan keamanan dasar.', 'warna': 0xFF2B2722},
  {'judul': 'Rekayasa Perangkat Lunak', 'penulis': 'Roger Pressman', 'kategori': 'RPL', 'tahun': 2021, 'hal': 700, 'desc': 'Proses pengembangan perangkat lunak, dari analisis sampai pengujian.', 'warna': 0xFF6B5636},
];

final List<Map<String, dynamic>> jurnal = [
  {'judul': 'Implementasi Flutter pada Aplikasi Akademik Mobile', 'penulis': 'A. Pratama, S. Dewi', 'tahun': 2025, 'kategori': 'Mobile', 'abstrak': 'Penelitian ini membahas penerapan Flutter untuk membangun aplikasi akademik lintas platform. Hasil uji menunjukkan waktu pengembangan lebih singkat dan tampilan yang konsisten.'},
  {'judul': 'Perancangan Sistem Informasi Berbasis Web dengan Laravel', 'penulis': 'B. Santoso', 'tahun': 2024, 'kategori': 'Web', 'abstrak': 'Artikel ini menjelaskan perancangan sistem informasi memakai framework Laravel, mulai dari analisis kebutuhan sampai pengujian fungsi.'},
  {'judul': 'Analisis Kinerja Basis Data Relasional Skala Kecil', 'penulis': 'R. Hidayat', 'tahun': 2024, 'kategori': 'Database', 'abstrak': 'Penelitian membandingkan kecepatan query pada beberapa pengaturan indeks. Indeks yang tepat mempercepat pencarian secara nyata.'},
  {'judul': 'Penerapan Metode Agile dalam Pengembangan Perangkat Lunak', 'penulis': 'M. Lestari', 'tahun': 2023, 'kategori': 'RPL', 'abstrak': 'Studi kasus penerapan Scrum pada tim kecil. Komunikasi tim membaik dan perubahan kebutuhan lebih mudah ditangani.'},
  {'judul': 'Keamanan Jaringan Nirkabel di Lingkungan Kampus', 'penulis': 'D. Kurniawan', 'tahun': 2023, 'kategori': 'Jaringan', 'abstrak': 'Penelitian menguji celah keamanan Wi-Fi kampus dan memberi saran perbaikan enkripsi serta pengaturan akses.'},
];

final List<String> hari = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu'];

final List<List<Map<String, String>>> jadwal = [
  [
    {'jam': '08.00 - 10.30', 'nama': 'Pemrograman Mobile', 'ruang': 'Lab 1', 'dosen': 'Hermanto, S.Kom, M.Kom'},
    {'jam': '13.00 - 15.30', 'nama': 'Pemrograman Web', 'ruang': 'Lab 2', 'dosen': 'Bu Sari'},
  ],
  [
    {'jam': '08.00 - 09.40', 'nama': 'Kalkulus', 'ruang': 'R. 201', 'dosen': 'Pak Budi'},
    {'jam': '10.30 - 12.10', 'nama': 'Basis Data', 'ruang': 'Lab 3', 'dosen': 'Bu Rina'},
  ],
  [
    {'jam': '08.00 - 10.30', 'nama': 'Jaringan Komputer', 'ruang': 'Lab Jaringan', 'dosen': 'Pak Dedi'},
  ],
  [
    {'jam': '08.00 - 09.40', 'nama': 'Rekayasa Perangkat Lunak', 'ruang': 'R. 105', 'dosen': 'Bu Maya'},
    {'jam': '13.00 - 14.40', 'nama': 'Statistika', 'ruang': 'R. 202', 'dosen': 'Pak Hadi'},
  ],
  [
    {'jam': '08.00 - 09.40', 'nama': 'Bahasa Inggris', 'ruang': 'R. 101', 'dosen': 'Bu Lina'},
  ],
  [
    {'jam': '09.00 - 11.00', 'nama': 'Praktikum Mandiri', 'ruang': 'Lab 1', 'dosen': 'Asisten Lab'},
  ],
];

final List<Map<String, dynamic>> tugasAwal = [
  {'judul': 'Laporan UTS Pemrograman Mobile', 'mk': 'Pemrograman Mobile', 'deadline': '31 Okt 2026, 23.59', 'done': false},
  {'judul': 'Latihan Soal Integral', 'mk': 'Kalkulus', 'deadline': '3 Nov 2026', 'done': false},
  {'judul': 'Rancangan ERD Perpustakaan', 'mk': 'Basis Data', 'deadline': '5 Nov 2026', 'done': false},
  {'judul': 'Essay Bahasa Inggris', 'mk': 'Bahasa Inggris', 'deadline': '28 Okt 2026', 'done': true},
  {'judul': 'Konfigurasi Router Dasar', 'mk': 'Jaringan Komputer', 'deadline': '26 Okt 2026', 'done': true},
];

final List<Map<String, dynamic>> presensi = [
  {'nama': 'Pemrograman Mobile', 'hadir': 10, 'izin': 0, 'sakit': 0, 'alpa': 0},
  {'nama': 'Pemrograman Web', 'hadir': 9, 'izin': 1, 'sakit': 0, 'alpa': 0},
  {'nama': 'Kalkulus', 'hadir': 7, 'izin': 1, 'sakit': 1, 'alpa': 0},
  {'nama': 'Basis Data', 'hadir': 9, 'izin': 0, 'sakit': 1, 'alpa': 0},
  {'nama': 'Jaringan Komputer', 'hadir': 8, 'izin': 0, 'sakit': 0, 'alpa': 1},
  {'nama': 'Rekayasa Perangkat Lunak', 'hadir': 10, 'izin': 0, 'sakit': 0, 'alpa': 0},
  {'nama': 'Statistika', 'hadir': 6, 'izin': 1, 'sakit': 1, 'alpa': 1},
  {'nama': 'Bahasa Inggris', 'hadir': 9, 'izin': 1, 'sakit': 0, 'alpa': 0},
];

final List<Map<String, String>> pengumuman = [
  {'judul': 'Jadwal Ujian Tengah Semester', 'tanggal': '19 Okt 2026', 'kategori': 'Akademik', 'isi': 'UTS dilaksanakan mulai 2 November 2026. Mahasiswa diharapkan memeriksa jadwal dan ruang ujian di portal akademik. Bawa kartu mahasiswa saat ujian.'},
  {'judul': 'Pembayaran UKT Semester Ganjil', 'tanggal': '15 Okt 2026', 'kategori': 'Keuangan', 'isi': 'Batas akhir pembayaran UKT adalah 30 Oktober 2026. Pembayaran dapat dilakukan melalui bank mitra kampus.'},
  {'judul': 'Lomba Desain Poster Tingkat Kampus', 'tanggal': '10 Okt 2026', 'kategori': 'Kegiatan', 'isi': 'Tema lomba: Teknologi untuk Masyarakat. Peserta mendaftar secara individu paling lambat 25 Oktober 2026.'},
  {'judul': 'Perpustakaan Tutup Sementara', 'tanggal': '5 Okt 2026', 'kategori': 'Fasilitas', 'isi': 'Perpustakaan tutup pada hari Sabtu karena pemeliharaan sistem. Layanan peminjaman kembali normal hari Senin.'},
];

final List<Map<String, dynamic>> aktivitas = [
  {'icon': Icons.login_rounded, 'judul': 'Masuk ke aplikasi', 'detail': 'Login berhasil dari perangkat ini', 'waktu': '08:15'},
  {'icon': Icons.fact_check_rounded, 'judul': 'Presensi Pemrograman Mobile', 'detail': 'Hadir tepat waktu', 'waktu': '08:30'},
  {'icon': Icons.campaign_rounded, 'judul': 'Membaca pengumuman', 'detail': 'Jadwal Ujian Tengah Semester', 'waktu': '09:40'},
  {'icon': Icons.assignment_turned_in_rounded, 'judul': 'Mengumpulkan tugas', 'detail': 'Essay Bahasa Inggris', 'waktu': '10:25'},
  {'icon': Icons.chat_bubble_rounded, 'judul': 'Mengirim pesan', 'detail': 'Pesan terkirim ke Dosen Pembimbing', 'waktu': '13:05'},
  {'icon': Icons.logout_rounded, 'judul': 'Keluar dari aplikasi', 'detail': 'Sesi berakhir', 'waktu': '16:30'},
];

final List<Map<String, String>> pesan = [
  {'nama': 'Dosen Pembimbing', 'isi': 'Jangan lupa kumpulkan laporan hari Jumat ya.', 'waktu': '13:05'},
  {'nama': 'Rina', 'isi': 'Tugas Pemrograman Mobile sudah selesai?', 'waktu': '11:20'},
  {'nama': 'Grup Kelas', 'isi': 'Besok kuliah dimulai jam 8 pagi.', 'waktu': 'Kemarin'},
  {'nama': 'Dimas', 'isi': 'Oke, nanti aku kirim filenya.', 'waktu': 'Kemarin'},
  {'nama': 'Admin Akademik', 'isi': 'KRS semester depan dibuka minggu ini.', 'waktu': 'Senin'},
];

final List<Map<String, dynamic>> notifikasi = [
  {'icon': Icons.event_rounded, 'judul': 'UTS dimulai 2 November', 'detail': 'Periksa jadwal dan ruang ujian.', 'waktu': '1 jam lalu', 'baru': true},
  {'icon': Icons.assignment_late_rounded, 'judul': 'Tugas hampir jatuh tempo', 'detail': 'Laporan UTS Pemrograman Mobile', 'waktu': '3 jam lalu', 'baru': true},
  {'icon': Icons.payments_rounded, 'judul': 'Batas UKT 30 Oktober', 'detail': 'Segera lakukan pembayaran.', 'waktu': 'Kemarin', 'baru': false},
  {'icon': Icons.grade_rounded, 'judul': 'Nilai baru tersedia', 'detail': 'Nilai Basis Data sudah diunggah.', 'waktu': '2 hari lalu', 'baru': false},
  {'icon': Icons.menu_book_rounded, 'judul': 'Buku baru di perpustakaan', 'detail': 'Flutter untuk Pemula tersedia.', 'waktu': '3 hari lalu', 'baru': false},
  {'icon': Icons.groups_rounded, 'judul': 'Undangan grup kelas', 'detail': 'Grup Kelas TI-3A menunggu Anda.', 'waktu': '4 hari lalu', 'baru': false},
];
