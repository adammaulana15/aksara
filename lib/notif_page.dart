import 'package:flutter/material.dart';
import 'data.dart';
import 'theme.dart';

class NotifPage extends StatelessWidget {
  const NotifPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Notifikasi', children: [
      InkHeader(
        label: 'NOTIFIKASI',
        title: 'Pemberitahuan Terbaru',
        stats: [('${notifikasi.length}', 'Total'), ('${notifikasi.where((n) => n['baru'] == true).length}', 'Baru')],
      ),
      for (final n in notifikasi)
        AppCard(
          child: Row(children: [
            IconBox(n['icon'] as IconData),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(n['judul'] as String,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 3),
                  Text(n['detail'] as String,
                      style: const TextStyle(fontSize: 12, color: C.muted)),
                ],
              ),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              if (n['baru'] == true)
                Container(
                    width: 9,
                    height: 9,
                    margin: const EdgeInsets.only(bottom: 6),
                    decoration: const BoxDecoration(color: C.gold, shape: BoxShape.circle)),
              Text(n['waktu'] as String,
                  style: const TextStyle(fontSize: 11, color: C.muted)),
            ]),
          ]),
        ),
    ]);
  }
}