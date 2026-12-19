import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/kab_kota_data.dart';
import '../providers/favorit_provider.dart';
import '../theme/tema.dart';
import '../widgets/kab_kota_card.dart';

class FavoritScreen extends StatelessWidget {
  const FavoritScreen({super.key, required this.onJelajah});

  final VoidCallback onJelajah;

  @override
  Widget build(BuildContext context) {
    final favorit = context.watch<FavoritProvider>();
    final daftar = daftarKabKota.where((k) => favorit.isFavorit(k.id)).toList();
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'KOLEKSI',
                            style: TextStyle(
                              color: Warna.laut,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.6,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Wilayah favorit',
                            style: TextStyle(
                              fontSize: 28,
                              height: 1.15,
                              color: Warna.lautTua,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            daftar.isEmpty
                                ? 'Simpan wilayah tujuan untuk perjalananmu.'
                                : 'Semua pilihanmu tersimpan di satu tempat.',
                            style: const TextStyle(
                              color: Warna.muted,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF1EA),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.bookmarks_rounded,
                        color: Warna.coral,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                if (daftar.isEmpty)
                  _FavoritKosong(onJelajah: onJelajah)
                else ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Warna.border),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.favorite_rounded,
                          color: Warna.coral,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '${daftar.length} wilayah tersimpan',
                            style: const TextStyle(
                              color: Warna.lautTua,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          '${daftar.length}',
                          style: const TextStyle(
                            color: Warna.laut,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final k in daftar) KabKotaCard(kabKota: k),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FavoritKosong extends StatelessWidget {
  const _FavoritKosong({required this.onJelajah});

  final VoidCallback onJelajah;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 30, 24, 26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Warna.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C173361),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              gradient: Warna.gradasi,
              borderRadius: BorderRadius.circular(28),
            ),
            child: const Icon(
              Icons.favorite_border_rounded,
              color: Colors.white,
              size: 42,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Belum ada wilayah tersimpan',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Warna.lautTua,
              fontSize: 19,
              height: 1.25,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Ketuk ikon hati di halaman detail untuk menyimpan wilayah favorit. Kamu bisa menemukannya kembali di sini.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Warna.muted, height: 1.55, fontSize: 13),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onJelajah,
              icon: const Icon(Icons.explore_rounded),
              label: const Text('Jelajahi wilayah'),
            ),
          ),
        ],
      ),
    );
  }
}
