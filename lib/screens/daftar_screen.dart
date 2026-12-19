import 'package:flutter/material.dart';

import '../data/kab_kota_data.dart';
import '../models/kab_kota.dart';
import '../theme/tema.dart';
import '../widgets/gambar.dart';
import 'detail_screen.dart';

// Beranda: sapaan, cuaca, banner, dan petak 12 kab/kota
class DaftarScreen extends StatefulWidget {
  const DaftarScreen({super.key});

  @override
  State<DaftarScreen> createState() => _DaftarScreenState();
}

class _DaftarScreenState extends State<DaftarScreen> {
  final _controllerCari = TextEditingController();
  String _cari = '';
  String _jenisDipilih = 'Semua';

  @override
  void dispose() {
    _controllerCari.dispose();
    super.dispose();
  }

  Widget _petak(BuildContext context, KabKota k, int kolom) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: Warna.border),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0D173B2E),
          blurRadius: 18,
          offset: Offset(0, 8),
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailScreen(kabKota: k)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 7,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  FotoWilayah(k.nama),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        k.jenis,
                        style: const TextStyle(
                          color: Warna.navy,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 9, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    k.nama,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Warna.navy,
                      fontSize: kolom == 2 ? 14 : 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 13,
                        color: Warna.coral,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          k.ibukota,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Warna.muted,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 16,
                        color: Warna.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final kataCari = _cari.toLowerCase().trim();
    final hasil = daftarKabKota.where((k) {
      final cocokNama =
          k.nama.toLowerCase().contains(kataCari) ||
          k.ibukota.toLowerCase().contains(kataCari) ||
          k.jenis.toLowerCase().contains(kataCari);
      final cocokJenis =
          _jenisDipilih == 'Semua' || k.jenis == _jenisDipilih;
      return cocokNama && cocokJenis;
    }).toList();
    const judul = TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w800,
      color: Warna.navy,
      letterSpacing: -0.4,
    );
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final lebar = constraints.maxWidth;
            final kolom = lebar >= 900
                ? 4
                : lebar >= 600
                ? 3
                : 2;
            final lebarKonten = lebar > 1160 ? 1160.0 : lebar;
            final lebarPeta = lebar >= 600 ? 240.0 : 132.0;
            final tinggiPeta = lebar >= 600 ? 180.0 : 132.0;
            return Center(
              child: SizedBox(
                width: lebarKonten,
                child: ListView(
                  padding: EdgeInsets.symmetric(
                    horizontal: lebar >= 900 ? 32 : 16,
                    vertical: 16,
                  ),
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: Warna.gradasi,
                            borderRadius: BorderRadius.circular(17),
                          ),
                          child: const Icon(
                            Icons.explore_rounded,
                            color: Warna.songket,
                            size: 27,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Jelajah Riau',
                                style: TextStyle(
                                  fontSize: 20,
                                  height: 1.15,
                                  fontWeight: FontWeight.w800,
                                  color: Warna.navy,
                                ),
                              ),
                              SizedBox(height: 3),
                              Text(
                                'Jurnal perjalanan di bumi Lancang Kuning',
                                style: TextStyle(
                                  color: Warna.muted,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Material(
                      color: Warna.navy,
                      borderRadius: BorderRadius.circular(28),
                      clipBehavior: Clip.antiAlias,
                      child: SizedBox(
                        height: 216,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            const DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: Warna.gradasi,
                              ),
                            ),
                            Positioned(
                              right: lebarPeta * 0.18,
                              top: -72,
                              child: Container(
                                width: 190,
                                height: 190,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.08),
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: -44,
                              bottom: -96,
                              child: Container(
                                width: 220,
                                height: 220,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Warna.gold.withValues(alpha: 0.18),
                                ),
                              ),
                            ),
                            Positioned(
                              top: (216 - tinggiPeta) / 2,
                              right: 16,
                              width: lebarPeta,
                              height: tinggiPeta,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.7),
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(24),
                                  child: Image.network(
                                    'https://upload.wikimedia.org/wikipedia/commons/5/5a/Riau_Regencies_Image.png',
                                    fit: BoxFit.contain,
                                    filterQuality: FilterQuality.high,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const Center(
                                              child: Icon(
                                                Icons.map_rounded,
                                                color: Warna.primary,
                                                size: 44,
                                              ),
                                            ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 16,
                              left: 16,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Warna.gold,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  'RIAU  ·  12 WILAYAH',
                                  style: TextStyle(
                                    color: Warna.navy,
                                    fontSize: 9,
                                    letterSpacing: 0.5,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 18,
                              right: lebarPeta + 28,
                              bottom: 30,
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Jejak Riau',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 27,
                                      height: 1.05,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Dari rimba hingga pesisir.',
                                    style: TextStyle(
                                      color: Color(0xFFDCE8D9),
                                      fontSize: 12,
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
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Warna.border),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0A173661),
                            blurRadius: 18,
                            offset: Offset(0, 7),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _controllerCari,
                        textInputAction: TextInputAction.search,
                        style: const TextStyle(
                          color: Warna.ink,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration(
                          filled: false,
                          hintText: 'Cari kabupaten, kota, atau ibu kota',
                          hintStyle: const TextStyle(
                            color: Warna.muted,
                            fontWeight: FontWeight.w500,
                          ),
                          prefixIconConstraints: const BoxConstraints(
                            minWidth: 56,
                            minHeight: 56,
                          ),
                          prefixIcon: const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Icon(
                              Icons.search_rounded,
                              color: Warna.primary,
                              size: 24,
                            ),
                          ),
                          suffixIcon: _cari.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: 'Hapus pencarian',
                                  onPressed: () {
                                    _controllerCari.clear();
                                    setState(() => _cari = '');
                                  },
                                  icon: Container(
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF1F4F8),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: const Icon(
                                      Icons.close_rounded,
                                      size: 18,
                                      color: Warna.muted,
                                    ),
                                  ),
                                ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 18,
                          ),
                        ),
                        onChanged: (v) => setState(() => _cari = v),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final jenis in const ['Semua', 'Kabupaten', 'Kota'])
                          InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () =>
                                setState(() => _jenisDipilih = jenis),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 9,
                              ),
                              decoration: BoxDecoration(
                                color: _jenisDipilih == jenis
                                    ? Warna.navy
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: _jenisDipilih == jenis
                                      ? Warna.navy
                                      : Warna.border,
                                ),
                              ),
                              child: Text(
                                jenis,
                                style: TextStyle(
                                  color: _jenisDipilih == jenis
                                      ? Colors.white
                                      : Warna.muted,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Expanded(
                          child: Text('Pilih tujuanmu', style: judul),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF2FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${hasil.length} wilayah',
                            style: const TextStyle(
                              color: Warna.primary,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      '12 kabupaten dan kota menanti untuk dijelajahi.',
                      style: TextStyle(color: Warna.muted, fontSize: 13),
                    ),
                    const SizedBox(height: 14),
                    if (hasil.isEmpty)
                      Container(
                        padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: Warna.border),
                        ),
                        child: const Column(
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 40,
                              color: Warna.muted,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Wilayah tidak ditemukan',
                              style: TextStyle(
                                color: Warna.navy,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Coba kata kunci kabupaten atau kota lainnya.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Warna.muted,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      GridView.count(
                        crossAxisCount: kolom,
                        childAspectRatio: kolom == 2 ? 0.82 : 0.86,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          for (final k in hasil) _petak(context, k, kolom),
                        ],
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
