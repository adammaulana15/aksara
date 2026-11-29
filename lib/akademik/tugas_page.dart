import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

class TugasPage extends StatefulWidget {
  const TugasPage({super.key});

  @override
  State<TugasPage> createState() => _TugasPageState();
}

class _TugasPageState extends State<TugasPage> {
  late final List<Map<String, dynamic>> _t = [for (final t in tugasAwal) Map.of(t)];

  // Ubah status selesai/belum, lalu setState agar tampilan diperbarui.
  void _toggle(int i, [bool? nilai]) {
    setState(() => _t[i]['done'] = nilai ?? !(_t[i]['done'] == true));
  }

  @override
  Widget build(BuildContext context) {
    final selesai = _t.where((t) => t['done'] == true).length;
    return AppPage(title: 'Tugas', children: [
      InkHeader(
          label: 'TUGAS',
          title: 'Daftar Tugas Kuliah',
          stats: [('${_t.length - selesai}', 'Belum'), ('$selesai', 'Selesai')]),
      for (int i = 0; i < _t.length; i++)
        AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: _t[i]['done'] == true ? 0.6 : 1,
          child: AppCard(
            onTap: () => _toggle(i),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: SizedBox(
                  width: 26,
                  height: 26,
                  child: Transform.scale(
                    scale: 1.2,
                    child: Checkbox(
                      value: _t[i]['done'] == true,
                      onChanged: (v) => _toggle(i, v),
                      activeColor: C.ink,
                      checkColor: C.cream,
                      side: const BorderSide(color: C.muted, width: 1.5),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(
                      child: Text(_t[i]['judul'],
                          style: TextStyle(
                              fontWeight: FontWeight.w700,
                              decoration:
                                  _t[i]['done'] == true ? TextDecoration.lineThrough : null)),
                    ),
                    const SizedBox(width: 8),
                    Tag(_t[i]['done'] == true ? 'Selesai' : 'Belum',
                        color: _t[i]['done'] == true ? C.ok : C.warn),
                  ]),
                  const SizedBox(height: 4),
                  Text(_t[i]['mk'], style: const TextStyle(fontSize: 12, color: C.muted)),
                  const SizedBox(height: 10),
                  Row(children: [
                    const Icon(Icons.event_rounded, size: 16, color: C.gold),
                    const SizedBox(width: 6),
                    Text(_t[i]['deadline'],
                        style: const TextStyle(fontSize: 12, color: C.soft)),
                  ]),
                ]),
              ),
            ]),
          ),
        ),
    ]);
  }
}
