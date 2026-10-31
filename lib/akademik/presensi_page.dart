import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

class PresensiPage extends StatelessWidget {
  const PresensiPage({super.key});

  int _tot(Map<String, dynamic> d) => (d['hadir'] + d['izin'] + d['sakit'] + d['alpa']) as int;

  Widget _mini(String k, int v, Color c) => Expanded(
        child: Column(children: [
          Text('$v', style: TextStyle(fontWeight: FontWeight.w800, color: c)),
          Text(k, style: const TextStyle(fontSize: 10, color: C.muted)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final hadir = presensi.fold<int>(0, (a, d) => a + (d['hadir'] as int));
    final total = presensi.fold<int>(0, (a, d) => a + _tot(d));
    return AppPage(title: 'Presensi', children: [
      InkHeader(label: 'PRESENSI', title: 'Rekap Kehadiran Semester Ini',
          stats: [('${(hadir / total * 100).round()}%', 'Kehadiran'), ('$hadir/$total', 'Pertemuan')]),
      for (final d in presensi)
        Builder(builder: (_) {
          final p = (d['hadir'] as int) / _tot(d);
          final w = p >= 0.85 ? C.ok : (p >= 0.75 ? C.warn : C.bad);
          return AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(child: Text(d['nama'], style: const TextStyle(fontWeight: FontWeight.w700))),
                Tag('${(p * 100).round()}%', color: w),
              ]),
              const SizedBox(height: 12),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: p),
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeOutCubic,
                builder: (_, v, __) => ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(value: v, minHeight: 8, backgroundColor: C.line, color: w),
                ),
              ),
              const SizedBox(height: 12),
              Row(children: [
                _mini('Hadir', d['hadir'], C.ok),
                _mini('Izin', d['izin'], C.gold),
                _mini('Sakit', d['sakit'], C.warn),
                _mini('Alpa', d['alpa'], C.bad),
              ]),
            ]),
          );
        }),
    ]);
  }
}
