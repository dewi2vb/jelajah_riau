import 'package:flutter/material.dart';

import '../data/kab_kota_data.dart';
import '../models/kab_kota.dart';
import '../theme/tema.dart';
import '../widgets/gambar.dart';
import '../widgets/peta_wilayah.dart';
import 'detail_screen.dart';

class PetaScreen extends StatefulWidget {
  const PetaScreen({super.key});

  @override
  State<PetaScreen> createState() => _PetaScreenState();
}

class _PetaScreenState extends State<PetaScreen> {
  KabKota? _wilayahDipilih;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: PetaWilayah(
              daftar: daftarKabKota,
              onPilih: (k) => setState(() => _wilayahDipilih = k),
            ),
          ),
          Positioned(
            top: MediaQuery.paddingOf(context).top + 12,
            left: 16,
            right: 16,
            child: Material(
              color: Colors.white,
              elevation: 3,
              shadowColor: const Color(0x1A102A43),
              borderRadius: BorderRadius.circular(20),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                child: Row(
                  children: [
                    Icon(Icons.map_rounded, color: Warna.primary),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Jelajahi Peta Riau',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Ketuk penanda untuk melihat wilayah',
                            style: TextStyle(fontSize: 12, color: Warna.muted),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.touch_app_rounded, color: Color(0xFF8A96A8)),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) => SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.18),
                  end: Offset.zero,
                ).animate(animation),
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: _wilayahDipilih == null
                  ? const SizedBox.shrink(key: ValueKey('empty'))
                  : _PilihanWilayahCard(
                      key: ValueKey(_wilayahDipilih!.id),
                      wilayah: _wilayahDipilih!,
                      onTutup: () => setState(() => _wilayahDipilih = null),
                      onBuka: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DetailScreen(kabKota: _wilayahDipilih!),
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PilihanWilayahCard extends StatelessWidget {
  const _PilihanWilayahCard({
    super.key,
    required this.wilayah,
    required this.onTutup,
    required this.onBuka,
  });

  final KabKota wilayah;
  final VoidCallback onTutup;
  final VoidCallback onBuka;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 8,
      shadowColor: const Color(0x33102A43),
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: onBuka,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: FotoWilayah(wilayah.nama, width: 58, height: 58),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            wilayah.nama,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Warna.navy,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${wilayah.jenis}  •  Ibu kota ${wilayah.ibukota}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF6D7585),
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'Ketuk untuk melihat detail',
                            style: TextStyle(
                              color: Warna.primary,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      color: Warna.laut,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Tutup pilihan',
            onPressed: onTutup,
            icon: const Icon(Icons.close_rounded),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
