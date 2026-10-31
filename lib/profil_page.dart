import 'package:flutter/material.dart';
import 'data.dart';
import 'login_page.dart';
import 'tentang_page.dart';
import 'theme.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  void _logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: C.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Keluar'),
        content: const Text('Apakah kamu yakin ingin keluar dari aplikasi?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal', style: TextStyle(color: C.muted))),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: C.ink, foregroundColor: C.cream),
            onPressed: () => Navigator.pushAndRemoveUntil(
                context, fadeSlide(const LoginPage()), (_) => false),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }

  Widget _info(IconData i, String t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(children: [
          Icon(i, size: 19, color: C.gold),
          const SizedBox(width: 12),
          Expanded(child: Text(t, style: const TextStyle(fontSize: 13))),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(title: 'Profil', children: [
      const SizedBox(height: 8),
      const Center(child: Foto(size: 120)),
      const SizedBox(height: 16),
      const Text(Me.nama, textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      const Text('${Me.nim} • ${Me.kelas}', textAlign: TextAlign.center,
          style: TextStyle(color: C.muted)),
      const SizedBox(height: 20),
      AppCard(
        child: Column(children: [
          _info(Icons.school_rounded, Me.prodi),
          _info(Icons.groups_rounded, 'Kelas ${Me.kelas}'),
          _info(Icons.email_rounded, Me.email),
          _info(Icons.phone_rounded, Me.hp),
        ]),
      ),
      AppCard(
        onTap: () => Navigator.push(context, fadeSlide(const TentangPage())),
        child: const Row(children: [
          IconBox(Icons.info_outline_rounded),
          SizedBox(width: 14),
          Expanded(child: Text('Biodata Aplikasi', style: TextStyle(fontWeight: FontWeight.w700))),
          Icon(Icons.chevron_right_rounded, color: C.muted),
        ]),
      ),
      AppCard(
        onTap: () => _logout(context),
        child: const Row(children: [
          IconBox(Icons.logout_rounded, dark: true),
          SizedBox(width: 14),
          Expanded(child: Text('Logout', style: TextStyle(fontWeight: FontWeight.w700))),
        ]),
      ),
    ]);
  }
}
