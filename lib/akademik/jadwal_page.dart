import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

class JadwalPage extends StatefulWidget {
  const JadwalPage({super.key});

  @override
  State<JadwalPage> createState() => _JadwalPageState();
}

class _JadwalPageState extends State<JadwalPage> {
  int _h = 0;

  @override
  Widget build(BuildContext context) {
    final total = jadwal.fold<int>(0, (a, b) => a + b.length);
    return AppPage(title: 'Jadwal', children: [
      InkHeader(label: 'JADWAL', title: 'Jadwal Kuliah Mingguan',
          stats: [('$total', 'Kelas / Minggu'), ('${hari.length}', 'Hari')]),
      SizedBox(
        height: 44,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: hari.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) {
            final on = i == _h;
            return GestureDetector(
              onTap: () => setState(() => _h = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: on ? C.ink : C.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: on ? C.ink : C.line),
                ),
                child: Text(hari[i],
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: on ? C.cream : C.ink)),
              ),
            );
          },
        ),
      ),
      const SizedBox(height: 16),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        transitionBuilder: (c, a) => FadeTransition(
            opacity: a,
            child: SlideTransition(
                position: Tween(begin: const Offset(0, 0.05), end: Offset.zero).animate(a), child: c)),
        child: Column(
          key: ValueKey(_h),
          children: [
            for (final k in jadwal[_h])
              AppCard(
                child: Row(children: [
                  const IconBox(Icons.schedule_rounded, dark: true),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(k['nama']!, style: const TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 3),
                      Text(k['jam']!, style: const TextStyle(fontSize: 12, color: C.muted)),
                      Text(k['dosen']!, style: const TextStyle(fontSize: 12, color: C.muted)),
                    ]),
                  ),
                  Tag(k['ruang']!, color: C.gold),
                ]),
              ),
          ],
        ),
      ),
    ]);
  }
}
