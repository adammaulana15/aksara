import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Palet warna Aksara: cream + hitam, aksen emas lembut.
class C {
  static const cream = Color(0xFFF5EFE6); // secondary / latar
  static const card = Color(0xFFFFFBF4);
  static const ink = Color(0xFF161616); // primary
  static const soft = Color(0xFF3B3B3B);
  static const muted = Color(0xFF8A8478);
  static const line = Color(0xFFE6DDCC);
  static const gold = Color(0xFFB8935A); // accent
  static const sand = Color(0xFFEBE2D0);
  static const ok = Color(0xFF4F7D5C);
  static const warn = Color(0xFFC08A3E);
  static const bad = Color(0xFFB5524A);
}

ThemeData buildTheme() => ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: C.cream,
      colorScheme: ColorScheme.fromSeed(seedColor: C.ink, surface: C.cream),
      textTheme: GoogleFonts.plusJakartaSansTextTheme()
          .apply(bodyColor: C.ink, displayColor: C.ink),
      appBarTheme: AppBarTheme(
        backgroundColor: C.cream,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        foregroundColor: C.ink,
        titleTextStyle: GoogleFonts.plusJakartaSans(
            fontSize: 17, fontWeight: FontWeight.w700, color: C.ink),
      ),
    );

/// Transisi halaman: fade + geser halus.
Route<T> fadeSlide<T>(Widget page) => PageRouteBuilder<T>(
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, a, __, child) {
        final c = CurvedAnimation(parent: a, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: c,
          child: SlideTransition(
            position: Tween(begin: const Offset(0.08, 0), end: Offset.zero)
                .animate(c),
            child: child,
          ),
        );
      },
    );

/// Animasi masuk bertahap (fade + naik).
class Reveal extends StatelessWidget {
  final Widget child;
  final int index;
  const Reveal({super.key, required this.child, this.index = 0});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 450 + min(index, 8) * 90),
      curve: Curves.easeOutCubic,
      builder: (_, v, ch) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, 26 * (1 - v)), child: ch),
      ),
      child: child,
    );
  }
}

class AppCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color? color;
  final EdgeInsets padding;
  const AppCard(
      {super.key,
      required this.child,
      this.onTap,
      this.color,
      this.padding = const EdgeInsets.all(16)});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: color ?? C.card,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: C.line),
        ),
        child: InkWell(
            onTap: onTap, child: Padding(padding: padding, child: child)),
      ),
    );
  }
}

class IconBox extends StatelessWidget {
  final IconData icon;
  final double size;
  final bool dark;
  const IconBox(this.icon, {super.key, this.size = 50, this.dark = false});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: dark ? C.ink : C.sand,
          borderRadius: BorderRadius.circular(size * 0.34),
        ),
        child: Icon(icon, size: size * 0.46, color: dark ? C.cream : C.ink),
      );
}

class Tag extends StatelessWidget {
  final String text;
  final Color color;
  const Tag(this.text, {super.key, this.color = C.ink});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: color.withOpacity(0.10),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(text,
            style: TextStyle(
                fontSize: 11, fontWeight: FontWeight.w700, color: color)),
      );
}

/// Kartu header hitam di setiap halaman menu.
class InkHeader extends StatelessWidget {
  final String label, title;
  final List<(String, String)> stats;
  const InkHeader(
      {super.key,
      required this.label,
      required this.title,
      this.stats = const []});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(22),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF111111), Color(0xFF2B2722)],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
              color: C.ink.withOpacity(0.18),
              blurRadius: 24,
              offset: const Offset(0, 10))
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -10,
            top: -10,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: C.gold.withOpacity(0.5), width: 1.5),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      color: C.gold,
                      fontSize: 11,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              Text(title,
                  style: const TextStyle(
                      color: C.cream,
                      fontSize: 22,
                      fontWeight: FontWeight.w800)),
              if (stats.isNotEmpty) ...[
                const SizedBox(height: 18),
                Container(height: 1, color: Colors.white12),
                const SizedBox(height: 16),
                Row(children: [
                  for (final s in stats)
                    Padding(
                      padding: const EdgeInsets.only(right: 30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.$1,
                              style: const TextStyle(
                                  color: C.cream,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800)),
                          const SizedBox(height: 2),
                          Text(s.$2,
                              style: const TextStyle(
                                  color: Colors.white54, fontSize: 12)),
                        ],
                      ),
                    ),
                ]),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Kerangka halaman: AppBar + isi dengan animasi masuk bertahap.
class AppPage extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final List<Widget>? actions;
  const AppPage(
      {super.key, required this.title, required this.children, this.actions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          for (int i = 0; i < children.length; i++)
            Reveal(index: i, child: children[i]),
        ],
      ),
    );
  }
}

class Logo extends StatelessWidget {
  final double size;
  const Logo({super.key, this.size = 48});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: C.ink,
          borderRadius: BorderRadius.circular(size * 0.32),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text('A',
                style: TextStyle(
                    color: C.cream,
                    fontSize: size * 0.52,
                    fontWeight: FontWeight.w900)),
            Positioned(
              right: size * 0.2,
              top: size * 0.2,
              child: Container(
                  width: size * 0.12,
                  height: size * 0.12,
                  decoration: const BoxDecoration(
                      color: C.gold, shape: BoxShape.circle)),
            ),
          ],
        ),
      );
}

/// Foto profil asli: simpan di assets/foto_profil.jpg
class Foto extends StatelessWidget {
  final double size;
  const Foto({super.key, this.size = 100});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
            shape: BoxShape.circle, border: Border.all(color: C.gold, width: 2)),
        child: ClipOval(
          child: Image.asset('assets/adam.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                  color: C.sand,
                  child: Icon(Icons.person, size: size * 0.5, color: C.muted))),
        ),
      );
}
