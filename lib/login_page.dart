import 'package:flutter/material.dart';
import 'data.dart';
import 'main_shell.dart';
import 'theme.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _user = TextEditingController();
  final _pass = TextEditingController();
  bool _hide = true;

  void _masuk() {
    if (_form.currentState!.validate()) {
      Navigator.pushAndRemoveUntil(
          context, fadeSlide(const MainShell()), (_) => false);
    }
  }

  InputDecoration _dec(String label, IconData icon, {Widget? suffix}) =>
      InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: C.muted),
        suffixIcon: suffix,
        filled: true,
        fillColor: C.card,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: C.line)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: C.line)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: C.ink, width: 1.6)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Reveal(index: 0, child: const Logo(size: 64)),
                  const SizedBox(height: 28),
                  Reveal(
                    index: 1,
                    child: const Text('Selamat datang\ndi Aksara',
                        style: TextStyle(
                            fontSize: 32, height: 1.2, fontWeight: FontWeight.w800)),
                  ),
                  const SizedBox(height: 8),
                  Reveal(
                    index: 2,
                    child: const Text('Masuk untuk melanjutkan.',
                        style: TextStyle(color: C.muted)),
                  ),
                  const SizedBox(height: 32),
                  Reveal(
                    index: 3,
                    child: TextFormField(
                      controller: _user,
                      decoration: _dec('NIM / Email', Icons.person_outline_rounded),
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'NIM/email wajib diisi' : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Reveal(
                    index: 4,
                    child: TextFormField(
                      controller: _pass,
                      obscureText: _hide,
                      decoration: _dec('Password', Icons.lock_outline_rounded,
                          suffix: IconButton(
                            icon: Icon(
                                _hide ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                color: C.muted),
                            onPressed: () => setState(() => _hide = !_hide),
                          )),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Password wajib diisi' : null,
                    ),
                  ),
                  const SizedBox(height: 26),
                  Reveal(
                    index: 5,
                    child: SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: FilledButton(
                        onPressed: _masuk,
                        style: FilledButton.styleFrom(
                          backgroundColor: C.ink,
                          foregroundColor: C.cream,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18)),
                        ),
                        child: const Text('Masuk',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Text('${App.nama} ${App.versi}',
                        style: const TextStyle(color: C.muted, fontSize: 12)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
