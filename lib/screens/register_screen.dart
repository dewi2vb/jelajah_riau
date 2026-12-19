import 'package:flutter/material.dart';

import '../theme/tema.dart';
import '../utils/validators.dart';
import '../widgets/auth_hero.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _konfirmasi = TextEditingController();
  bool _sembunyiPassword = true;
  bool _sembunyiKonfirmasi = true;

  @override
  void dispose() {
    _nama.dispose();
    _email.dispose();
    _password.dispose();
    _konfirmasi.dispose();
    super.dispose();
  }

  void _daftar() {
    if (!_form.currentState!.validate()) return;
    Navigator.pop(context, {
      'email': _email.text.trim(),
      'password': _password.text,
    });
  }

  Widget _field(
    String label,
    TextEditingController c,
    FormFieldValidator<String> cek,
    IconData icon, {
    bool rahasia = false,
    bool tersembunyi = true,
    VoidCallback? onToggle,
    TextInputType? keyboard,
  }) => TextFormField(
    controller: c,
    validator: cek,
    obscureText: rahasia && tersembunyi,
    keyboardType: keyboard,
    textInputAction: rahasia && label == 'Konfirmasi password'
        ? TextInputAction.done
        : null,
    onFieldSubmitted: rahasia && label == 'Konfirmasi password'
        ? (_) => _daftar()
        : null,
    textCapitalization: keyboard == TextInputType.emailAddress
        ? TextCapitalization.none
        : TextCapitalization.words,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      suffixIcon: rahasia
          ? IconButton(
              tooltip: tersembunyi ? 'Tampilkan $label' : 'Sembunyikan $label',
              onPressed: onToggle,
              icon: Icon(
                tersembunyi
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            )
          : null,
    ),
  );

  Widget _formDaftar() => Form(
    key: _form,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Buat akunmu',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Warna.lautTua,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Simpan wilayah favorit dan mulai merencanakan penjelajahanmu.',
          style: TextStyle(color: Warna.muted, height: 1.45),
        ),
        const SizedBox(height: 24),
        _field('Nama', _nama, validasiNama, Icons.person_outline_rounded),
        const SizedBox(height: 12),
        _field(
          'Email',
          _email,
          validasiEmail,
          Icons.mail_outline_rounded,
          keyboard: TextInputType.emailAddress,
        ),
        const SizedBox(height: 12),
        _field(
          'Password',
          _password,
          validasiPassword,
          Icons.lock_outline_rounded,
          rahasia: true,
          tersembunyi: _sembunyiPassword,
          onToggle: () =>
              setState(() => _sembunyiPassword = !_sembunyiPassword),
        ),
        const SizedBox(height: 12),
        _field(
          'Konfirmasi password',
          _konfirmasi,
          (v) => validasiKonfirmasi(v, _password.text),
          Icons.lock_reset_rounded,
          rahasia: true,
          tersembunyi: _sembunyiKonfirmasi,
          onToggle: () =>
              setState(() => _sembunyiKonfirmasi = !_sembunyiKonfirmasi),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: _daftar,
          icon: const Icon(Icons.arrow_forward_rounded),
          label: const Text('Buat akun'),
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
            void kembali() => Navigator.pop(context);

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
                        Expanded(
                          flex: 5,
                          child: AuthHero(
                            wilayah: 'Kuantan Singingi',
                            judul: 'Perjalananmu dimulai di sini.',
                            deskripsi: 'Temukan ragam budaya dan destinasi khas di setiap sudut Riau.',
                            onKembali: kembali,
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
                                  child: _formDaftar(),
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
                  SizedBox(
                    height: 260,
                    child: AuthHero(
                      wilayah: 'Kuantan Singingi',
                      judul: 'Perjalananmu dimulai di sini.',
                      deskripsi: 'Temukan ragam budaya dan destinasi khas di setiap sudut Riau.',
                      onKembali: kembali,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: _formDaftar(),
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
