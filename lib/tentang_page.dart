import 'package:flutter/material.dart';
import 'data.dart';
import 'theme.dart';

class TentangPage extends StatelessWidget {
  const TentangPage({super.key});

  Widget _row(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 9),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(width: 120, child: Text(k, style: const TextStyle(color: C.muted, fontSize: 13))),
          Expanded(child: Text(v, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13))),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Biodata Aplikasi', children: [
      const Center(child: Foto(size: 130)),
      const SizedBox(height: 14),
      const Text(Me.nama, textAlign: TextAlign.center,
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
      const SizedBox(height: 18),
      AppCard(
        child: Column(children: [
          _row('Nama Lengkap', Me.nama),
          _row('NIM', Me.nim),
          _row('Program Studi', Me.prodi),
          _row('Kelas', Me.kelas),
          _row('Email', Me.email),
          _row('No. HP', Me.hp),
        ]),
      ),
      AppCard(
        child: Column(children: [
          Row(children: [
            const Logo(size: 54),
            const SizedBox(width: 14),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(App.nama, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              Text(App.versi, style: const TextStyle(color: C.gold, fontWeight: FontWeight.w700)),
            ]),
          ]),
          const Divider(height: 28, color: C.line),
          _row('Mata Kuliah', 'Pemrograman Mobile'),
          _row('Dosen Pengampu', 'Hermanto, S.Kom, M.Kom'),
          _row('Tahun Akademik', '2026/2027'),
          _row('Framework', 'Flutter'),
        ]),
      ),
    ]);
  }
}
