import 'package:flutter/material.dart';

import '../theme/tema.dart';
import '../utils/validators.dart';
import '../widgets/auth_hero.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final Map<String, String> _akun = {'admin@jelajahriau.id': 'riau123'};
  bool _loading = false;
  bool _sembunyi = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _masuk() async {
    if (_loading) return;
    if (!_form.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    final email = _email.text.trim();
    if (_akun[email] == _password.text) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen(email: email)),
      );
    } else {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email atau password salah')),
      );
    }
  }

  Widget _formMasuk(BuildContext context) => Form(
    key: _form,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Selamat datang kembali',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Warna.lautTua,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Masuk dan lanjutkan penjelajahanmu di Riau.',
          style: TextStyle(color: Warna.muted, height: 1.45),
        ),
        const SizedBox(height: 28),
        TextFormField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Email',
            prefixIcon: Icon(Icons.mail_outline_rounded),
          ),
          validator: validasiEmail,
        ),
        const SizedBox(height: 14),
        TextFormField(
          controller: _password,
          obscureText: _sembunyi,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _masuk(),
          decoration: InputDecoration(
            labelText: 'Password',
            prefixIcon: const Icon(Icons.lock_outline_rounded),
            suffixIcon: IconButton(
              tooltip: _sembunyi
                  ? 'Tampilkan password'
                  : 'Sembunyikan password',
              icon: Icon(
                _sembunyi
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
              onPressed: () => setState(() => _sembunyi = !_sembunyi),
            ),
          ),
          validator: validasiPassword,
        ),
        const SizedBox(height: 22),
        FilledButton(
          onPressed: _loading ? null : _masuk,
          child: Text(_loading ? 'Memproses...' : 'Masuk'),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const Text(
              'Belum punya akun?',
              style: TextStyle(color: Warna.muted),
            ),
            TextButton(
              onPressed: _loading
                  ? null
                  : () async {
                      final hasil = await Navigator.push<Map<String, String>>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RegisterScreen(),
                        ),
                      );
                      if (!context.mounted || hasil == null) return;
                      final email = hasil['email'];
                      final password = hasil['password'];
                      if (email == null || password == null) return;
                      setState(() {
                        _akun[email] = password;
                        _email.text = email;
                        _password.text = password;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Akun berhasil didaftarkan. Silakan pilih Masuk.',
                          ),
                        ),
                      );
                    },
              child: const Text('Daftar'),
            ),
          ],
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Warna.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth >= 900) {
              final lebar = constraints.maxWidth - 48;
              final tinggi = constraints.maxHeight - 48;
              final tinggiCard = tinggi > 720 ? 720.0 : tinggi;
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),
                child: Center(
                  child: Container(
                    width: lebar > 1180 ? 1180 : lebar,
                    height: tinggiCard,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x15102A43),
                          blurRadius: 32,
                          offset: Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          flex: 5,
                          child: AuthHero(
                            wilayah: 'Siak',
                            judul: 'Temukan sisi lain Riau.',
                            deskripsi: 'Kenali budaya, destinasi, dan cerita dari 12 kabupaten dan kota.',
                          ),
                        ),
                        Expanded(
                          flex: 4,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 48,
                              vertical: 32,
                            ),
                            child: Center(
                              child: SingleChildScrollView(
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 420,
                                  ),
                                  child: _formMasuk(context),
                                ),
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
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(
                    height: 280,
                    child: AuthHero(
                      wilayah: 'Siak',
                      judul: 'Temukan sisi lain Riau.',
                      deskripsi: 'Kenali budaya, destinasi, dan cerita dari 12 kabupaten dan kota.',
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: _formMasuk(context),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
