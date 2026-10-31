import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

class NilaiPage extends StatelessWidget {
  const NilaiPage({super.key});

  Color _warna(String h) => h.startsWith('A') ? C.ok : (h.startsWith('B') ? C.gold : C.warn);

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Nilai', children: [
      InkHeader(label: 'NILAI', title: 'Hasil Studi Semester Ini', stats: [
        (ips.toStringAsFixed(2), 'IPS'),
        ('3.58', 'IPK'),
        ('$totalSks', 'SKS'),
      ]),
      for (final m in mk)
        AppCard(
          child: Column(children: [
            Row(children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: _warna(m['huruf']).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16)),
                child: Text(m['huruf'],
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: _warna(m['huruf']))),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(m['nama'], style: const TextStyle(fontWeight: FontWeight.w700)),
                  Text('${m['sks']} SKS', style: const TextStyle(fontSize: 12, color: C.muted)),
                ]),
              ),
              Text('${m['angka']}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            ]),
            const SizedBox(height: 12),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: (m['angka'] as int) / 100),
              duration: const Duration(milliseconds: 1100),
              curve: Curves.easeOutCubic,
              builder: (_, v, __) => ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                    value: v, minHeight: 7, backgroundColor: C.line, color: _warna(m['huruf'])),
              ),
            ),
          ]),
        ),
    ]);
  }
}
