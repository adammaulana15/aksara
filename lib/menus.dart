import 'package:flutter/material.dart';
import 'akademik/mata_kuliah_page.dart';
import 'akademik/nilai_page.dart';
import 'akademik/buku_page.dart';
import 'akademik/jurnal_page.dart';
import 'akademik/jadwal_page.dart';
import 'akademik/tugas_page.dart';
import 'akademik/presensi_page.dart';
import 'akademik/pengumuman_page.dart';

class MenuItem {
  final String title;
  final IconData icon;
  final Widget Function() page;
  const MenuItem(this.title, this.icon, this.page);
}

final List<MenuItem> menus = [
  MenuItem('Mata Kuliah', Icons.menu_book_rounded, () => const MataKuliahPage()),
  MenuItem('Nilai', Icons.bar_chart_rounded, () => const NilaiPage()),
  MenuItem('Buku', Icons.auto_stories_rounded, () => const BukuPage()),
  MenuItem('Jurnal', Icons.article_rounded, () => const JurnalPage()),
  MenuItem('Jadwal', Icons.calendar_month_rounded, () => const JadwalPage()),
  MenuItem('Tugas', Icons.assignment_rounded, () => const TugasPage()),
  MenuItem('Presensi', Icons.fact_check_rounded, () => const PresensiPage()),
  MenuItem('Pengumuman', Icons.campaign_rounded, () => const PengumumanPage()),
];
