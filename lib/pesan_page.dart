import 'package:flutter/material.dart';
import 'data.dart';
import 'theme.dart';

class Avatar extends StatelessWidget {
  final String nama;
  final double size;
  const Avatar(this.nama, {super.key, this.size = 50});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: const BoxDecoration(color: C.ink, shape: BoxShape.circle),
        child: Text(nama[0],
            style: TextStyle(color: C.cream, fontSize: size * 0.4, fontWeight: FontWeight.w800)),
      );
}

class PesanPage extends StatelessWidget {
  const PesanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Pesan', children: [
      InkHeader(label: 'PESAN', title: 'Percakapan', stats: [('${pesan.length}', 'Obrolan')]),
      for (final p in pesan)
        AppCard(
          onTap: () => Navigator.push(context, fadeSlide(ChatPage(p['nama']!, p['isi']!))),
          child: Row(children: [
            Avatar(p['nama']!),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p['nama']!, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text(p['isi']!, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: C.muted)),
              ]),
            ),
            Text(p['waktu']!, style: const TextStyle(fontSize: 11, color: C.muted)),
          ]),
        ),
    ]);
  }
}

class ChatPage extends StatefulWidget {
  final String nama, awal;
  const ChatPage(this.nama, this.awal, {super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _c = TextEditingController();
  final _scroll = ScrollController();
  late final List<Map<String, dynamic>> _chat = [
    {'isi': widget.awal, 'saya': false}
  ];

  void _turun() => WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scroll.hasClients) {
          _scroll.animateTo(_scroll.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
        }
      });

  void _kirim() {
    final t = _c.text.trim();
    if (t.isEmpty) return;
    setState(() => _chat.add({'isi': t, 'saya': true}));
    _c.clear();
    _turun();
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() => _chat.add({'isi': 'Baik, terima kasih ya 🙏', 'saya': false}));
      _turun();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.nama)),
      body: Column(children: [
        Expanded(
          child: ListView.builder(
            controller: _scroll,
            padding: const EdgeInsets.all(16),
            itemCount: _chat.length,
            itemBuilder: (_, i) {
              final saya = _chat[i]['saya'] as bool;
              return TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOutBack,
                builder: (_, v, ch) => Transform.scale(
                    scale: 0.8 + 0.2 * v,
                    alignment: saya ? Alignment.centerRight : Alignment.centerLeft,
                    child: Opacity(opacity: v.clamp(0, 1), child: ch)),
                child: Align(
                  alignment: saya ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
                    decoration: BoxDecoration(
                      color: saya ? C.ink : C.card,
                      borderRadius: BorderRadius.circular(20),
                      border: saya ? null : Border.all(color: C.line),
                    ),
                    child: Text(_chat[i]['isi'], style: TextStyle(color: saya ? C.cream : C.ink)),
                  ),
                ),
              );
            },
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: _c,
                  onSubmitted: (_) => _kirim(),
                  decoration: InputDecoration(
                    hintText: 'Tulis pesan...',
                    filled: true,
                    fillColor: C.card,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: C.line)),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: C.line)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: _kirim,
                style: IconButton.styleFrom(backgroundColor: C.ink, foregroundColor: C.cream),
                icon: const Icon(Icons.send_rounded),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}
