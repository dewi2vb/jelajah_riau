import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/tema.dart';
import 'gambar.dart';

class AuthHero extends StatelessWidget {
  const AuthHero({
    super.key,
    required this.wilayah,
    required this.judul,
    required this.deskripsi,
    this.onKembali,
  });

  final String wilayah;
  final String judul;
  final String deskripsi;
  final VoidCallback? onKembali;

  Future<void> _bukaSumberFoto(BuildContext context) async {
    final sumber = sumberFoto(wilayah);
    if (sumber == null) return;
    final berhasil = await launchUrl(
      sumber,
      mode: LaunchMode.externalApplication,
    ).catchError((_) => false);
    if (!berhasil && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak bisa membuka sumber foto')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final lebar = MediaQuery.sizeOf(context).width;
    final desktop = lebar >= 900;
    return ClipRRect(
      borderRadius: desktop
          ? BorderRadius.zero
          : const BorderRadius.vertical(bottom: Radius.circular(28)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          FotoWilayah(wilayah),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x77173361),
                  Color(0x22173361),
                  Color(0xE6173361),
                ],
                stops: [0, 0.34, 1],
              ),
            ),
          ),
          if (onKembali != null)
            Positioned(
              top: 16,
              left: 16,
              child: IconButton.filledTonal(
                tooltip: 'Kembali',
                onPressed: onKembali,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.18),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.arrow_back_rounded),
              ),
            ),
          Positioned(
            top: 16,
            right: 16,
            child: IconButton.filledTonal(
              tooltip: 'Sumber foto dan lisensi',
              onPressed: () => _bukaSumberFoto(context),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.18),
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.photo_library_outlined),
            ),
          ),
          Positioned(
            left: desktop ? 40 : 24,
            right: desktop ? 40 : 24,
            bottom: desktop ? 52 : 28,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.explore_rounded,
                      color: Warna.songket,
                      size: 22,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'JELAJAH RIAU',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.92),
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.6,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  judul,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: desktop ? 38 : 30,
                    height: 1.08,
                    letterSpacing: -0.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  deskripsi,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.82),
                    fontSize: desktop ? 15 : 13,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
