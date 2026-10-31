import 'package:flutter/material.dart';
import 'all_menu_page.dart';
import 'data.dart';
import 'menus.dart';
import 'notif_page.dart';
import 'theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final tugas = tugasAwal.firstWhere((t) => t['done'] == false);
    final items = <Widget>[
      // Header
      Row(children: [
        const Logo(size: 46),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('AKSARA',
                  style: TextStyle(
                      fontSize: 12, letterSpacing: 3, fontWeight: FontWeight.w800, color: C.gold)),
              Text('Portal Mahasiswa',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.push(context, fadeSlide(const NotifPage())),
          child: Stack(clipBehavior: Clip.none, children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                  color: C.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: C.line)),
              child: const Icon(Icons.notifications_none_rounded),
            ),
            Positioned(
              right: 2,
              top: 2,
              child: Container(
                  width: 11,
                  height: 11,
                  decoration: BoxDecoration(
                      color: C.gold,
                      shape: BoxShape.circle,
                      border: Border.all(color: C.cream, width: 2))),
            ),
          ]),
        ),
      ]),
      const SizedBox(height: 26),
      Text('Halo, ${Me.panggilan} 👋',
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      const Text('Siap belajar dan berkembang hari ini?',
          style: TextStyle(color: C.muted)),
      const SizedBox(height: 22),
      InkHeader(
        label: 'AKADEMIK SAYA',
        title: 'Semester Berjalan 2026/2027',
        stats: [('$totalSks', 'SKS'), ('${mk.length}', 'Mata Kuliah'), (ips.toStringAsFixed(2), 'IPS')],
      ),
      // Widget tambahan: tugas terdekat
      AppCard(
        color: C.sand,
        child: Row(children: [
          const IconBox(Icons.alarm_rounded, dark: true),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('TUGAS TERDEKAT',
                    style: TextStyle(
                        fontSize: 10, letterSpacing: 1.6, fontWeight: FontWeight.w800, color: C.gold)),
                const SizedBox(height: 4),
                Text(tugas['judul'] as String,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(tugas['deadline'] as String,
                    style: const TextStyle(fontSize: 12, color: C.muted)),
              ],
            ),
          ),
        ]),
      ),
      const SizedBox(height: 8),
      Row(children: [
        const Expanded(
          child: Text('Menu Akademik',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
        ),
        TextButton(
          onPressed: () => Navigator.push(context, fadeSlide(const AllMenuPage())),
          child: const Text('Lihat semua',
              style: TextStyle(color: C.gold, fontWeight: FontWeight.w700)),
        ),
      ]),
      const SizedBox(height: 8),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: menus.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, mainAxisSpacing: 16, crossAxisSpacing: 8, childAspectRatio: 0.78),
        itemBuilder: (_, i) => Reveal(
          index: i,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => Navigator.push(context, fadeSlide(menus[i].page())),
            child: Column(children: [
              IconBox(menus[i].icon, size: 60),
              const SizedBox(height: 8),
              Text(menus[i].title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: C.soft)),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 16),
      AppCard(
        child: Row(children: [
          const IconBox(Icons.lightbulb_outline_rounded),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tetap Semangat!', style: TextStyle(fontWeight: FontWeight.w800)),
                SizedBox(height: 4),
                Text('Kelola aktivitas kuliahmu dan raih prestasi terbaik setiap hari.',
                    style: TextStyle(fontSize: 12, height: 1.5, color: C.muted)),
              ],
            ),
          ),
        ]),
      ),
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          for (int i = 0; i < items.length; i++)
            Reveal(index: i, child: items[i]),
        ],
      ),
    );
  }
}
