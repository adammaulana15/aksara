import 'package:flutter/material.dart';
import 'data.dart';
import 'theme.dart';

class AktivitasPage extends StatelessWidget {
  const AktivitasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Aktivitas', children: [
      InkHeader(label: 'AKTIVITAS', title: 'Riwayat Hari Ini',
          stats: [('${aktivitas.length}', 'Aktivitas tercatat')]),
      for (int i = 0; i < aktivitas.length; i++)
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Column(children: [
              Container(
                width: 38,
                height: 38,
                decoration: const BoxDecoration(color: C.ink, shape: BoxShape.circle),
                child: Icon(aktivitas[i]['icon'] as IconData, size: 18, color: C.cream),
              ),
              if (i != aktivitas.length - 1)
                Expanded(child: Container(width: 2, color: C.line)),
            ]),
            const SizedBox(width: 14),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: AppCard(
                  child: Row(children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(aktivitas[i]['judul'], style: const TextStyle(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 3),
                        Text(aktivitas[i]['detail'], style: const TextStyle(fontSize: 12, color: C.muted)),
                      ]),
                    ),
                    Text(aktivitas[i]['waktu'], style: const TextStyle(fontSize: 12, color: C.gold, fontWeight: FontWeight.w700)),
                  ]),
                ),
              ),
            ),
          ]),
        ),
    ]);
  }
}
