import 'package:flutter/material.dart';
import 'menus.dart';
import 'theme.dart';

class AllMenuPage extends StatelessWidget {
  const AllMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Semua Menu', children: [
      const InkHeader(label: 'MENU', title: 'Semua Menu Akademik'),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: menus.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.25),
        itemBuilder: (_, i) => TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.6, end: 1),
          duration: Duration(milliseconds: 350 + i * 70),
          curve: Curves.easeOutBack,
          builder: (_, v, ch) => Transform.scale(scale: v, child: ch),
          child: Material(
            color: C.card,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: const BorderSide(color: C.line)),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => Navigator.push(context, fadeSlide(menus[i].page())),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconBox(menus[i].icon, dark: true, size: 44),
                    Text(menus[i].title,
                        style: const TextStyle(fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}
