import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

class JadwalPage extends StatelessWidget {
  const JadwalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final total = jadwal.fold<int>(0, (a, b) => a + b.length);
    // Tab awal = hari ini (Senin-Sabtu); Minggu otomatis ke Senin.
    final awal = (DateTime.now().weekday - 1).clamp(0, hari.length - 1);

    return DefaultTabController(
      length: hari.length,
      initialIndex: awal,
      child: Scaffold(
        appBar: AppBar(title: const Text('Jadwal')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Reveal(
                child: InkHeader(
                    label: 'JADWAL',
                    title: 'Jadwal Kuliah Mingguan',
                    stats: [('$total', 'Kelas / Minggu'), ('${hari.length}', 'Hari')]),
              ),
            ),
            TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                color: C.ink,
                borderRadius: BorderRadius.circular(16),
              ),
              labelColor: C.cream,
              unselectedLabelColor: C.ink,
              labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              labelPadding: const EdgeInsets.symmetric(horizontal: 20),
              splashBorderRadius: BorderRadius.circular(16),
              tabs: [for (final h in hari) Tab(height: 42, text: h)],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  for (int d = 0; d < hari.length; d++) _HariList(kelas: jadwal[d]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HariList extends StatelessWidget {
  final List<Map<String, String>> kelas;
  const _HariList({required this.kelas});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        if (kelas.isEmpty)
          const Padding(
              padding: EdgeInsets.all(30),
              child: Center(child: Text('Tidak ada kelas', style: TextStyle(color: C.muted)))),
        for (int i = 0; i < kelas.length; i++)
          Reveal(
            index: i,
            child: AppCard(
              child: Row(children: [
                const IconBox(Icons.schedule_rounded, dark: true),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(kelas[i]['nama']!, style: const TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 3),
                    Text(kelas[i]['jam']!, style: const TextStyle(fontSize: 12, color: C.muted)),
                    Text(kelas[i]['dosen']!, style: const TextStyle(fontSize: 12, color: C.muted)),
                  ]),
                ),
                Tag(kelas[i]['ruang']!, color: C.gold),
              ]),
            ),
          ),
      ],
    );
  }
}
