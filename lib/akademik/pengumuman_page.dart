import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

class PengumumanPage extends StatelessWidget {
  const PengumumanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Pengumuman', children: [
      InkHeader(label: 'PENGUMUMAN', title: 'Informasi Terbaru Kampus',
          stats: [('${pengumuman.length}', 'Pengumuman')]),
      for (final p in pengumuman)
        AppCard(
          onTap: () => Navigator.push(context, fadeSlide(PengumumanDetail(p))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Tag(p['kategori']!, color: C.gold),
              const Spacer(),
              Text(p['tanggal']!, style: const TextStyle(fontSize: 12, color: C.muted)),
            ]),
            const SizedBox(height: 10),
            Text(p['judul']!, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(p['isi']!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, height: 1.5, color: C.muted)),
          ]),
        ),
    ]);
  }
}

class PengumumanDetail extends StatelessWidget {
  final Map<String, String> p;
  const PengumumanDetail(this.p, {super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Detail Pengumuman', children: [
      InkHeader(label: '${p['kategori']} • ${p['tanggal']}'.toUpperCase(), title: p['judul']!),
      AppCard(child: Text(p['isi']!, style: const TextStyle(height: 1.7, color: C.soft))),
    ]);
  }
}
