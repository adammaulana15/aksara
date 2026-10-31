import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

class MataKuliahPage extends StatelessWidget {
  const MataKuliahPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Mata Kuliah', children: [
      InkHeader(
          label: 'MATA KULIAH',
          title: 'Semester Berjalan',
          stats: [('$totalSks', 'SKS'), ('${mk.length}', 'Mata Kuliah')]),
      for (final m in mk)
        AppCard(
          onTap: () => Navigator.push(context, fadeSlide(MataKuliahDetail(m))),
          child: Row(children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(color: C.sand, borderRadius: BorderRadius.circular(18)),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('${m['sks']}',
                    style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
                const Text('SKS', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: C.gold)),
              ]),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(m['nama'] as String, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text('${m['kode']} • ${m['dosen']}',
                    style: const TextStyle(fontSize: 12, color: C.muted)),
              ]),
            ),
            const Icon(Icons.chevron_right_rounded, color: C.muted),
          ]),
        ),
    ]);
  }
}

class MataKuliahDetail extends StatelessWidget {
  final Map<String, dynamic> m;
  const MataKuliahDetail(this.m, {super.key});

  Widget _row(IconData i, String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(children: [
          Icon(i, size: 20, color: C.gold),
          const SizedBox(width: 12),
          Text(k, style: const TextStyle(color: C.muted)),
          const Spacer(),
          Flexible(child: Text(v, textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.w700))),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Detail Mata Kuliah', children: [
      InkHeader(label: m['kode'] as String, title: m['nama'] as String),
      AppCard(
        child: Column(children: [
          _row(Icons.tag_rounded, 'Kode', m['kode'] as String),
          _row(Icons.layers_rounded, 'SKS', '${m['sks']} SKS'),
          _row(Icons.person_rounded, 'Dosen', m['dosen'] as String),
          _row(Icons.schedule_rounded, 'Jadwal', m['jadwal'] as String),
          _row(Icons.grade_rounded, 'Nilai', '${m['huruf']} (${m['angka']})'),
        ]),
      ),
    ]);
  }
}
