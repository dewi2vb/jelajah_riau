import 'package:flutter/material.dart';

import '../theme/tema.dart';
import '../utils/validators.dart';

class EditProfilScreen extends StatefulWidget {
  const EditProfilScreen({super.key, required this.nama});

  final String nama;

  @override
  State<EditProfilScreen> createState() => _EditProfilScreenState();
}

class _EditProfilScreenState extends State<EditProfilScreen> {
  final _form = GlobalKey<FormState>();
  late final _nama = TextEditingController(text: widget.nama);

  String get _inisial {
    final nama = _nama.text.trim();
    if (nama.isEmpty) return 'J';
    return nama.substring(0, 1).toUpperCase();
  }

  void _perbaruiPratinjau() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _nama.addListener(_perbaruiPratinjau);
  }

  @override
  void dispose() {
    _nama.removeListener(_perbaruiPratinjau);
    _nama.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Warna.background,
      appBar: AppBar(
        title: const Text(
          'Edit Profil',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        backgroundColor: Warna.background,
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton(
            tooltip: 'Kembali',
            style: IconButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Warna.navy,
            ),
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: Warna.border),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0D173361),
                            blurRadius: 22,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.manage_accounts_rounded,
                                color: Warna.primary,
                                size: 22,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'IDENTITAS PENJELAJAH',
                                style: TextStyle(
                                  color: Warna.primary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.1,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Container(
                                width: 74,
                                height: 74,
                                decoration: BoxDecoration(
                                  gradient: Warna.gradasi,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFFE8EFFA),
                                    width: 4,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  _inisial,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Nama tampilan',
                                      style: TextStyle(
                                        color: Warna.muted,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'Ubah nama profil Anda',
                                      style: TextStyle(
                                        color: Warna.navy,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Warna.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Informasi profil',
                            style: TextStyle(
                              color: Warna.navy,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _nama,
                            validator: validasiNama,
                            textCapitalization: TextCapitalization.words,
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) {
                              if (_form.currentState!.validate()) {
                                Navigator.pop(context, _nama.text.trim());
                              }
                            },
                            decoration: InputDecoration(
                              labelText: 'Nama',
                              hintText: 'Contoh: Firdafid',
                              prefixIcon: const Icon(
                                Icons.person_outline_rounded,
                              ),
                              suffixIcon: _nama.text.isEmpty
                                  ? null
                                  : IconButton(
                                      tooltip: 'Hapus nama',
                                      onPressed: _nama.clear,
                                      icon: const Icon(
                                        Icons.close_rounded,
                                        size: 18,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () {
                        if (_form.currentState!.validate()) {
                          Navigator.pop(context, _nama.text.trim());
                        }
                      },
                      icon: const Icon(Icons.check_circle_rounded),
                      label: const Text('Simpan perubahan'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
