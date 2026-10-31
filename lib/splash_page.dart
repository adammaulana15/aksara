import 'package:flutter/material.dart';
import 'data.dart';
import 'login_page.dart';
import 'theme.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1500))
    ..forward();
  late final Animation<double> _scale =
      Tween(begin: 0.5, end: 1.0).animate(CurvedAnimation(parent: _c, curve: Curves.easeOutBack));
  late final Animation<double> _fade =
      CurvedAnimation(parent: _c, curve: Curves.easeIn);

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2800), () {
      if (mounted) Navigator.pushReplacement(context, fadeSlide(const LoginPage()));
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.ink,
      body: Center(
        child: FadeTransition(
          opacity: _fade,
          child: ScaleTransition(
            scale: _scale,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: C.cream,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: const Text('A',
                      style: TextStyle(
                          color: C.ink, fontSize: 52, fontWeight: FontWeight.w900)),
                ),
                const SizedBox(height: 24),
                Text(App.nama.toUpperCase(),
                    style: const TextStyle(
                        color: C.cream,
                        fontSize: 28,
                        letterSpacing: 8,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                const Text('Portal Mahasiswa',
                    style: TextStyle(color: C.gold, fontSize: 13, letterSpacing: 2)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
