import 'package:flutter/material.dart';
import 'splash_page.dart';
import 'theme.dart';

void main() => runApp(const AksaraApp());

class AksaraApp extends StatelessWidget {
  const AksaraApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Aksara',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        home: const SplashPage(),
      );
}
