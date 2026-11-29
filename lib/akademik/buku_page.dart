import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

class BookCover extends StatelessWidget {
  final Map<String, dynamic> b;
  final double w, h;
  const BookCover(this.b, {super.key, this.w = 54, this.h = 74});

  @override
  Widget build(BuildContext context) => Container(
        width: w,
        height: h,
        padding: EdgeInsets.all(w * 0.12),
        alignment: Alignment.bottomLeft,
        decoration: BoxDecoration(
          color: Color(b['warna'] as int),
          borderRadius: BorderRadius.circular(w * 0.14),
          boxShadow: [BoxShadow(color: C.ink.withOpacity(0.2), blurRadius: 10, offset: const Offset(3, 5))],
        ),
        child: Text((b['judul'] as String).toUpperCase(),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: C.cream, fontSize: w * 0.12, fontWeight: FontWeight.w800)),
      );
}

class BukuPage extends StatefulWidget {
  const BukuPage({super.key});

  @override
  State<BukuPage> createState() => _BukuPageState();
}

class _BukuPageState extends State<BukuPage> {
  final _ctrl = TextEditingController();
  String _q = '';
  String _kat = 'Semua';

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Widget _chips(List<String> kats) => SizedBox(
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
      );

  @override
  Widget build(BuildContext context) {
    final kats = ['Semua', ...{for (final b in buku) b['kategori'] as String}];
    final hasil = buku.where((b) {
      final cocokKat = _kat == 'Semua' || b['kategori'] == _kat;
      final cocokCari =
          '${b['judul']} ${b['penulis']}'.toLowerCase().contains(_q.toLowerCase());
      return cocokKat && cocokCari;
    }).toList();

    return AppPage(title: 'Buku', children: [
      InkHeader(label: 'BUKU', title: 'Perpustakaan Digital', stats: [
        ('${buku.length}', 'Koleksi'),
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
      _chips(kats),
      const SizedBox(height: 14),
      if (hasil.isEmpty)
        const Padding(
            padding: EdgeInsets.all(30),
            child: Center(child: Text('Buku tidak ditemukan', style: TextStyle(color: C.muted)))),
      for (final b in hasil)
        AppCard(
          onTap: () => Navigator.push(context, fadeSlide(BukuDetail(b))),
          child: Row(children: [
            BookCover(b),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(b['judul'], style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(b['penulis'], style: const TextStyle(fontSize: 12, color: C.muted)),
                const SizedBox(height: 8),
                Tag(b['kategori'], color: C.gold),
              ]),
            ),
          ]),
        ),
    ]);
  }
}

class BukuDetail extends StatelessWidget {
  final Map<String, dynamic> b;
  const BukuDetail(this.b, {super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Detail Buku', children: [
      Center(child: BookCover(b, w: 150, h: 210)),
      const SizedBox(height: 22),
      Text(b['judul'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      Text(b['penulis'], textAlign: TextAlign.center, style: const TextStyle(color: C.muted)),
      const SizedBox(height: 18),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            Column(children: [Text('${b['tahun']}', style: const TextStyle(fontWeight: FontWeight.w800)), const Text('Tahun', style: TextStyle(fontSize: 11, color: C.muted))]),
            Column(children: [Text('${b['hal']}', style: const TextStyle(fontWeight: FontWeight.w800)), const Text('Halaman', style: TextStyle(fontSize: 11, color: C.muted))]),
            Column(children: [Text(b['kategori'], style: const TextStyle(fontWeight: FontWeight.w800)), const Text('Kategori', style: TextStyle(fontSize: 11, color: C.muted))]),
          ]),
          const Divider(height: 28, color: C.line),
          const Text('Deskripsi', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(b['desc'], style: const TextStyle(color: C.soft, height: 1.5)),
        ]),
      ),
    ]);
  }
}
