import 'package:flutter/material.dart';
import 'home_page.dart';
import 'aktivitas_page.dart';
import 'pesan_page.dart';
import 'profil_page.dart';
import 'theme.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _i = 0;
  final _pages = const [HomePage(), AktivitasPage(), PesanPage(), ProfilPage()];
  final _nav = const [
    (Icons.home_rounded, 'Beranda'),
    (Icons.timeline_rounded, 'Aktivitas'),
    (Icons.chat_bubble_rounded, 'Pesan'),
    (Icons.person_rounded, 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        child: KeyedSubtree(key: ValueKey(_i), child: _pages[_i]),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: C.ink,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                  color: C.ink.withOpacity(0.25),
                  blurRadius: 20,
                  offset: const Offset(0, 8))
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (int k = 0; k < _nav.length; k++)
                GestureDetector(
                  onTap: () => setState(() => _i = k),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    padding: EdgeInsets.symmetric(
                        horizontal: _i == k ? 18 : 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: _i == k ? C.cream : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(_nav[k].$1,
                              size: 22, color: _i == k ? C.ink : Colors.white60),
                          if (_i == k) ...[
                            const SizedBox(width: 8),
                            Text(_nav[k].$2,
                                style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: C.ink)),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
