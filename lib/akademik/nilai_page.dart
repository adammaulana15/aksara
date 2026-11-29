import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

Color _warna(String h) => h.startsWith('A') ? C.ok : (h.startsWith('B') ? C.gold : C.warn);

class NilaiPage extends StatelessWidget {
  const NilaiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Nilai', children: [
      InkHeader(label: 'NILAI', title: 'Hasil Studi Semester Ini', stats: [
        (ips.toStringAsFixed(2), 'IPS'),
        ('3.58', 'IPK'),
        ('$totalSks', 'SKS'),
      ]),
      const _GrafikNilai(),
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
                  Text('${m['kode']} • ${m['sks']} SKS',
                      style: const TextStyle(fontSize: 12, color: C.muted)),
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

/// Grafik batang nilai per mata kuliah (tanpa package tambahan).
class _GrafikNilai extends StatelessWidget {
  const _GrafikNilai();

  static const double _tinggi = 170;
  static const List<int> _garis = [0, 25, 50, 75, 100];

  @override
  Widget build(BuildContext context) {
    final rata = mk.fold<int>(0, (a, m) => a + (m['angka'] as int)) / mk.length;

    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Expanded(
            child: Text('Grafik Nilai', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
          ),
          Tag('Rata-rata ${rata.toStringAsFixed(1)}', color: C.gold),
        ]),
        const SizedBox(height: 22),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Label sumbu Y
          SizedBox(
            width: 28,
            height: _tinggi,
            child: Stack(clipBehavior: Clip.none, children: [
              for (final v in _garis)
                Positioned(
                  left: 0,
                  right: 6,
                  bottom: _tinggi * v / 100 - 7,
                  child: Text('$v',
                      textAlign: TextAlign.right,
                      style: const TextStyle(fontSize: 10, color: C.muted)),
                ),
            ]),
          ),
          // Area grafik
          Expanded(
            child: Column(children: [
              SizedBox(
                height: _tinggi,
                child: Stack(clipBehavior: Clip.none, children: [
                  for (final v in _garis)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: _tinggi * v / 100,
                      child: Container(height: 1, color: C.line),
                    ),
                  Row(children: [
                    for (final m in mk)
                      Expanded(
                        child: SizedBox(
                          height: _tinggi,
                          child: TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0, end: (m['angka'] as int) / 100),
                            duration: const Duration(milliseconds: 1100),
                            curve: Curves.easeOutCubic,
                            builder: (_, v, __) {
                              final tinggiBar = _tinggi * v;
                              return Stack(clipBehavior: Clip.none, children: [
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: 0,
                                  child: Center(
                                    child: Container(
                                      width: 18,
                                      height: tinggiBar,
                                      decoration: BoxDecoration(
                                        color: _warna(m['huruf']),
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(7)),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: tinggiBar + 3,
                                  child: Center(
                                    child: Text('${(v * 100).round()}',
                                        style: const TextStyle(
                                            fontSize: 10, fontWeight: FontWeight.w800)),
                                  ),
                                ),
                              ]);
                            },
                          ),
                        ),
                      ),
                  ]),
                ]),
              ),
              const SizedBox(height: 8),
              // Label sumbu X (kode mata kuliah)
              Row(children: [
                for (final m in mk)
                  Expanded(
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(m['kode'],
                            style: const TextStyle(fontSize: 9, color: C.muted, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ),
              ]),
            ]),
          ),
        ]),
        const SizedBox(height: 16),
        Row(children: const [
          _Legenda(C.ok, 'A'),
          SizedBox(width: 16),
          _Legenda(C.gold, 'B'),
          SizedBox(width: 16),
          _Legenda(C.warn, 'C'),
        ]),
      ]),
    );
  }
}

class _Legenda extends StatelessWidget {
  final Color color;
  final String teks;
  const _Legenda(this.color, this.teks);

  @override
  Widget build(BuildContext context) => Row(children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
        ),
        const SizedBox(width: 6),
        Text(teks, style: const TextStyle(fontSize: 11, color: C.soft, fontWeight: FontWeight.w600)),
      ]);
}
