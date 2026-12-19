import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorit_provider.dart';
import '../theme/tema.dart';
import '../widgets/gambar.dart';
import 'edit_profil_screen.dart';
import 'login_screen.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key, required this.email});

  final String email;

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  late String _nama = widget.email.split('@').first;

  String get _inisial {
    final nama = _nama.trim();
    return nama.isEmpty ? 'J' : nama.substring(0, 1).toUpperCase();
  }

  Future<void> _edit() async {
    final namaBaru = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => EditProfilScreen(nama: _nama)),
    );
    if (!mounted || namaBaru == null) return;
    setState(() => _nama = namaBaru);
  }

  void _keluar() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final jumlahFavorit = context.watch<FavoritProvider>().jumlah;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 32),
              children: [
                const Text(
                  'AKUN SAYA',
                  style: TextStyle(
                    color: Warna.laut,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.6,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Profil saya',
                  style: TextStyle(
                    fontSize: 28,
                    height: 1.15,
                    color: Warna.lautTua,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.6,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Kelola informasi akun dan wilayah tersimpan.',
                  style: TextStyle(color: Warna.muted, height: 1.45),
                ),
                const SizedBox(height: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: SizedBox(
                    height: 224,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const FotoWilayah('Siak'),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0x140F2847), Color(0xCC0F2847)],
                              stops: [0.2, 1],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 16,
                          left: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.24),
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.explore_rounded,
                                  color: Warna.songket,
                                  size: 16,
                                ),
                                SizedBox(width: 7),
                                Text(
                                  'JELAJAH RIAU',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 20,
                          right: 20,
                          bottom: 20,
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.24),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.6),
                                  ),
                                ),
                                child: CircleAvatar(
                                  radius: 30,
                                  backgroundColor: Colors.white,
                                  child: Text(
                                    _inisial,
                                    style: const TextStyle(
                                      color: Warna.lautTua,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _nama,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 21,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      widget.email,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const _IkonProfil(
                              icon: Icons.bookmarks_rounded,
                              backgroundColor: Color(0xFFFFF1EA),
                              foregroundColor: Warna.coral,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Koleksi favorit',
                                    style: TextStyle(
                                      color: Warna.lautTua,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    jumlahFavorit == 0
                                        ? 'Simpan wilayah yang menarik bagimu'
                                        : '$jumlahFavorit wilayah disimpan',
                                    style: const TextStyle(
                                      color: Warna.muted,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              constraints: const BoxConstraints(minWidth: 48),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 9,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF1EA),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                '$jumlahFavorit',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Warna.coral,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            color: Warna.background,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                jumlahFavorit == 0
                                    ? Icons.bookmark_add_outlined
                                    : Icons.auto_awesome_rounded,
                                color: Warna.laut,
                                size: 19,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  jumlahFavorit == 0
                                      ? 'Tambahkan wilayah dari halaman detail agar mudah ditemukan kembali.'
                                      : 'Temukan kembali pilihanmu saat merencanakan perjalanan.',
                                  style: const TextStyle(
                                    color: Warna.muted,
                                    fontSize: 13,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.only(left: 4, top: 4, bottom: 8),
                  child: Text(
                    'Pengaturan akun',
                    style: TextStyle(
                      color: Warna.lautTua,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        leading: const _IkonProfil(
                          icon: Icons.manage_accounts_rounded,
                          backgroundColor: Color(0xFFEAF2FF),
                        ),
                        title: const Text(
                          'Edit nama profil',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: const Text(
                          'Ubah nama yang terlihat di profil',
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: Color(0xFF8A96A8),
                        ),
                        onTap: _edit,
                      ),
                      const Divider(height: 1, indent: 72),
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        leading: const _IkonProfil(
                          icon: Icons.logout_rounded,
                          backgroundColor: Color(0xFFFFF1EA),
                          foregroundColor: Color(0xFFB42332),
                        ),
                        title: const Text(
                          'Keluar dari akun',
                          style: TextStyle(
                            color: Color(0xFFB42332),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: const Text(
                          'Akhiri sesi dan kembali ke halaman masuk',
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: Color(0xFFB42332),
                        ),
                        onTap: _keluar,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _IkonProfil extends StatelessWidget {
  const _IkonProfil({
    required this.icon,
    this.backgroundColor = const Color(0xFFEAF2FF),
    this.foregroundColor = Warna.laut,
  });

  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Icon(icon, color: foregroundColor, size: 23),
    );
  }
}
