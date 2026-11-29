import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

class JurnalPage extends StatefulWidget {
  const JurnalPage({super.key});

  @override
  State<JurnalPage> createState() => _JurnalPageState();
}

class _JurnalPageState extends State<JurnalPage> {
  final _ctrl = TextEditingController();
  String _q = '';
  String _kat = 'Semua';

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final kats = ['Semua', ...{for (final j in jurnal) j['kategori'] as String}];
    final hasil = jurnal.where((j) {
      final cocokKat = _kat == 'Semua' || j['kategori'] == _kat;
      final cocokCari =
          '${j['judul']} ${j['penulis']}'.toLowerCase().contains(_q.toLowerCase());
      return cocokKat && cocokCari;
    }).toList();

    return AppPage(title: 'Jurnal', children: [
      InkHeader(label: 'JURNAL', title: 'Referensi Ilmiah', stats: [
        ('${jurnal.length}', 'Jurnal'),
        ('${kats.length - 1}', 'Kategori'),
      ]),
      TextField(
        controller: _ctrl,
        onChanged: (v) => setState(() => _q = v),
        decoration: InputDecoration(
          hintText: 'Cari judul atau penulis...',
          prefixIcon: const Icon(Icons.search_rounded, color: C.muted),
          suffixIcon: _q.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(Icons.close_rounded, color: C.muted),
                  onPressed: () {
                    _ctrl.clear();
                    setState(() => _q = '');
                  },
                ),
          filled: true,
          fillColor: C.card,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: C.line)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: C.line)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: C.ink)),
        ),
      ),
      const SizedBox(height: 12),
      SizedBox(
        height: 40,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: kats.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) {
            final on = kats[i] == _kat;
            return GestureDetector(
              onTap: () => setState(() => _kat = kats[i]),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(horizontal: 18),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: on ? C.ink : C.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: on ? C.ink : C.line),
                ),
                child: Text(kats[i],
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: on ? C.cream : C.ink)),
              ),
            );
          },
        ),
      ),
      const SizedBox(height: 14),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: Column(
          key: ValueKey(_kat),
          children: [
            if (hasil.isEmpty)
              const Padding(
                  padding: EdgeInsets.all(30),
                  child: Center(child: Text('Jurnal tidak ditemukan', style: TextStyle(color: C.muted)))),
            for (final j in hasil)
              AppCard(
                onTap: () => Navigator.push(context, fadeSlide(JurnalDetail(j))),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const IconBox(Icons.article_rounded),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(j['judul'], style: const TextStyle(fontWeight: FontWeight.w700, height: 1.35)),
                      const SizedBox(height: 6),
                      Text('${j['penulis']} • ${j['tahun']}', style: const TextStyle(fontSize: 12, color: C.muted)),
                      const SizedBox(height: 8),
                      Tag(j['kategori'], color: C.gold),
                    ]),
                  ),
                ]),
              ),
          ],
        ),
      ),
    ]);
  }
}

class JurnalDetail extends StatelessWidget {
  final Map<String, dynamic> j;
  const JurnalDetail(this.j, {super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Detail Jurnal', children: [
      InkHeader(label: '${j['kategori']} • ${j['tahun']}'.toUpperCase(), title: j['judul']),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Penulis', style: TextStyle(color: C.muted, fontSize: 12)),
          Text(j['penulis'], style: const TextStyle(fontWeight: FontWeight.w700)),
          const Divider(height: 28, color: C.line),
          const Text('Abstrak', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(j['abstrak'], style: const TextStyle(color: C.soft, height: 1.6)),
        ]),
      ),
    ]);
  }
}
