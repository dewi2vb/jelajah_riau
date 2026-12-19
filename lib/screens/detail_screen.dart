import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/kontak.dart';
import '../data/wilayah_lanjutan.dart';
import '../models/kab_kota.dart';
import '../providers/favorit_provider.dart';
import '../theme/tema.dart';
import '../utils/tautan_wilayah.dart';
import '../widgets/cuaca_card.dart';
import '../widgets/gambar.dart';
import '../widgets/peta_wilayah.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.kabKota});

  final KabKota kabKota;

  Future<void> _buka(BuildContext context, Uri uri) async {
    final ok = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    ).catchError((_) => false);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak bisa membuka aplikasi')),
      );
    }
  }

  Future<void> _tampilkanDialer(BuildContext context) async {
    final lanjut = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Siap menelepon?',
              style: TextStyle(
                color: Warna.lautTua,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FB),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.phone_rounded, color: Warna.laut),
                  const SizedBox(width: 12),
                  SelectableText(
                    nomorContoh,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Nomor ini hanya contoh untuk latihan. Aplikasi telepon akan terbuka dengan nomor terisi; panggilan tidak dimulai otomatis.',
              style: TextStyle(color: Warna.muted, height: 1.4),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () => Navigator.pop(sheetContext, true),
              icon: const Icon(Icons.call_rounded),
              label: const Text('Buka aplikasi telepon'),
            ),
          ],
        ),
      ),
    );
    if (lanjut != true || !context.mounted) return;
    await _buka(context, Uri(scheme: 'tel', path: nomorContoh));
  }

  Future<void> _bagikan(BuildContext context) async {
    final teks = teksBagikanWilayah(kabKota);
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'Bagikan ${kabKota.nama}',
                style: const TextStyle(
                  color: Warna.lautTua,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: const _IkonBadge(icon: Icons.copy_rounded, size: 40),
              title: const Text('Salin informasi dan tautan peta'),
              onTap: () async {
                Navigator.pop(sheetContext);
                try {
                  await Clipboard.setData(ClipboardData(text: teks));
                } catch (error) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Gagal menyalin informasi: $error'),
                      ),
                    );
                  }
                  return;
                }
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Informasi destinasi berhasil disalin'),
                    ),
                  );
                }
              },
            ),
            ListTile(
              leading: const _IkonBadge(
                icon: Icons.chat_rounded,
                size: 40,
                backgroundColor: Color(0xFFE8F7F1),
                foregroundColor: Color(0xFF14805E),
              ),
              title: const Text('Bagikan melalui WhatsApp'),
              onTap: () {
                Navigator.pop(sheetContext);
                _buka(context, Uri.https('wa.me', '/', {'text': teks}));
              },
            ),
            ListTile(
              leading: const _IkonBadge(
                icon: Icons.alternate_email_rounded,
                size: 40,
                backgroundColor: Color(0xFFFFF3D6),
                foregroundColor: Color(0xFF9A6700),
              ),
              title: const Text('Bagikan melalui email'),
              onTap: () {
                Navigator.pop(sheetContext);
                _buka(
                  context,
                  Uri(
                    scheme: 'mailto',
                    queryParameters: {
                      'subject': 'Jelajah Riau - ${kabKota.namaLengkap}',
                      'body': teks,
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favorit = context.watch<FavoritProvider>().isFavorit(kabKota.id);
    final informasi = informasiWilayah[kabKota.nama]!;
    final tema = Theme.of(context);
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Warna.lautTua,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                tooltip: 'Bagikan wilayah',
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.18),
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.28)),
                  shape: const CircleBorder(),
                ),
                icon: const Icon(Icons.share_rounded),
                onPressed: () => _bagikan(context),
              ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: favorit ? 'Hapus dari favorit' : 'Simpan ke favorit',
                style: IconButton.styleFrom(
                  backgroundColor: favorit
                      ? const Color(0xFFFFE6E9)
                      : Colors.white.withValues(alpha: 0.18),
                  foregroundColor: favorit ? Colors.red : Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.28)),
                  shape: const CircleBorder(),
                ),
                icon: Icon(
                  favorit
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                ),
                onPressed: () =>
                    context.read<FavoritProvider>().toggle(kabKota.id),
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                kabKota.nama,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  FotoWilayah(kabKota.nama),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0x330F2847), Color(0xCC0F2847)],
                        stops: [0.15, 1],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    bottom: 58,
                    child: Container(
                      width: 112,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        '${kabKota.jenis.toUpperCase()} RIAU',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Warna.lautTua,
                          fontSize: 10,
                          letterSpacing: 0.7,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final lebar = constraints.maxWidth;
                final padding = lebar >= 900 ? 32.0 : 16.0;
                final duaKolom = lebar >= 760;
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1100),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(padding, 20, padding, 32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              const _IkonBadge(
                                icon: Icons.explore_rounded,
                                size: 48,
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      kabKota.namaLengkap,
                                      style: tema.textTheme.headlineSmall
                                          ?.copyWith(
                                            color: Warna.lautTua,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: -0.4,
                                          ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      'Profil ${kabKota.jenis.toLowerCase()} • Ibu kota ${kabKota.ibukota}',
                                      style: const TextStyle(
                                        color: Warna.muted,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            kabKota.deskripsi,
                            style: tema.textTheme.bodyLarge?.copyWith(
                              color: const Color(0xFF5D6678),
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 14),
                          OutlinedButton.icon(
                            onPressed: () => context
                                .read<FavoritProvider>()
                                .toggle(kabKota.id),
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size.fromHeight(52),
                              foregroundColor: favorit
                                  ? const Color(0xFFB42332)
                                  : Warna.laut,
                              backgroundColor: favorit
                                  ? const Color(0xFFFFF1F2)
                                  : Colors.white,
                              side: BorderSide(
                                color: favorit
                                    ? const Color(0xFFF0C8CC)
                                    : const Color(0xFFB8D1F8),
                              ),
                            ),
                            icon: Icon(
                              favorit
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                            ),
                            label: Text(
                              favorit
                                  ? 'Hapus dari favorit'
                                  : 'Simpan ke favorit',
                            ),
                          ),
                          if (sumberFoto(kabKota.nama) != null)
                            Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton.icon(
                                onPressed: () =>
                                    _buka(context, sumberFoto(kabKota.nama)!),
                                icon: const Icon(
                                  Icons.photo_library_outlined,
                                  size: 18,
                                ),
                                label: const Text('Sumber foto & lisensi'),
                              ),
                            ),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEAF2FF),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFD8E5FA),
                              ),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.offline_pin_outlined,
                                  color: Warna.laut,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'Data wilayah, kecamatan, wisata, dan favorit tersedia tanpa internet. Peta, foto, dan cuaca memerlukan koneksi.',
                                    style: TextStyle(
                                      color: Warna.lautTua,
                                      fontSize: 12,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (duaKolom)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      _InfoWilayah(kabKota: kabKota),
                                      const SizedBox(height: 12),
                                      CuacaCard(
                                        lat: kabKota.lat,
                                        lon: kabKota.lon,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(child: _PetaDetail(kabKota: kabKota)),
                              ],
                            )
                          else
                            Column(
                              children: [
                                _InfoWilayah(kabKota: kabKota),
                                const SizedBox(height: 12),
                                CuacaCard(lat: kabKota.lat, lon: kabKota.lon),
                                const SizedBox(height: 12),
                                _PetaDetail(kabKota: kabKota),
                              ],
                            ),
                          const SizedBox(height: 20),
                          _KecamatanSection(
                            wilayah: kabKota,
                            kecamatan: informasi.kecamatan,
                            onBuka: (uri) => _buka(context, uri),
                          ),
                          const SizedBox(height: 12),
                          _WisataSection(
                            wilayah: kabKota,
                            wisata: informasi.wisata,
                            onBuka: (uri) => _buka(context, uri),
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              SizedBox(
                                width: duaKolom ? 210 : double.infinity,
                                child: FilledButton.icon(
                                  onPressed: () => _buka(
                                    context,
                                    tautanArahWilayah(kabKota),
                                  ),
                                  icon: const Icon(Icons.directions_rounded),
                                  label: const Text('Dapatkan petunjuk arah'),
                                ),
                              ),
                              SizedBox(
                                width: duaKolom ? 210 : double.infinity,
                                child: OutlinedButton.icon(
                                  onPressed: () => _buka(
                                    context,
                                    Uri.https(
                                      'id.wikipedia.org',
                                      '/wiki/${kabKota.namaLengkap.replaceAll(' ', '_')}',
                                    ),
                                  ),
                                  icon: const Icon(Icons.menu_book_rounded),
                                  label: const Text('Lihat di Wikipedia'),
                                ),
                              ),
                              SizedBox(
                                width: duaKolom ? 180 : double.infinity,
                                child: OutlinedButton.icon(
                                  onPressed: () => _tampilkanDialer(context),
                                  icon: const Icon(Icons.phone_rounded),
                                  label: const Text('Nomor kontak'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _KecamatanSection extends StatelessWidget {
  const _KecamatanSection({
    required this.wilayah,
    required this.kecamatan,
    required this.onBuka,
  });

  final KabKota wilayah;
  final List<String> kecamatan;
  final ValueChanged<Uri> onBuka;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const _IkonBadge(
                  icon: Icons.location_city_rounded,
                  backgroundColor: Color(0xFFEAF2FF),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kecamatan (${kecamatan.length})',
                        style: const TextStyle(
                          color: Warna.lautTua,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Pilih kecamatan untuk melihat lokasinya di peta.',
                        style: TextStyle(color: Warna.muted, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final nama in kecamatan)
                  ActionChip(
                    avatar: const Icon(Icons.location_on_outlined, size: 18),
                    label: Text(nama),
                    onPressed: () => onBuka(
                      tautanPetaLokasi('$nama, ${wilayah.nama}, Riau'),
                    ),
                  ),
              ],
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => onBuka(tautanDaftarKecamatan(wilayah)),
                icon: const Icon(Icons.open_in_new_rounded, size: 18),
                label: const Text('Daftar kecamatan & kelurahan lengkap'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WisataSection extends StatelessWidget {
  const _WisataSection({
    required this.wilayah,
    required this.wisata,
    required this.onBuka,
  });

  final KabKota wilayah;
  final List<String> wisata;
  final ValueChanged<Uri> onBuka;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                _IkonBadge(
                  icon: Icons.attractions_rounded,
                  backgroundColor: Color(0xFFFFF3D6),
                  foregroundColor: Color(0xFF9A6700),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rekomendasi wisata',
                        style: TextStyle(
                          color: Warna.lautTua,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Ketuk destinasi untuk melihat lokasi di peta.',
                        style: TextStyle(color: Warna.muted, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final tigaKolom = constraints.maxWidth >= 620;
                final cards = [
                  for (var i = 0; i < wisata.length; i++)
                    _WisataCard(
                      nama: wisata[i],
                      wilayah: wilayah,
                      urutan: i,
                      onBuka: onBuka,
                    ),
                ];
                if (tigaKolom) {
                  return Row(
                    children: [
                      for (final card in cards)
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: card == cards.last ? 0 : 10,
                            ),
                            child: SizedBox(height: 178, child: card),
                          ),
                        ),
                    ],
                  );
                }
                return Column(
                  children: [
                    for (final card in cards)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: card == cards.last ? 0 : 10,
                        ),
                        child: SizedBox(
                          height: 150,
                          width: double.infinity,
                          child: card,
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _WisataCard extends StatelessWidget {
  const _WisataCard({
    required this.nama,
    required this.wilayah,
    required this.urutan,
    required this.onBuka,
  });

  final String nama;
  final KabKota wilayah;
  final int urutan;
  final ValueChanged<Uri> onBuka;

  String? get _fotoAset {
    if (nama == 'Asia Heritage') {
      return 'assets/wisata/asia_heritage.jpg';
    }
    if (nama == 'Pantai Koneng') {
      return 'assets/wisata/pantai_koneng.jpg';
    }
    if (nama == 'Pantai Rupat Utara') {
      return 'assets/wisata/pantai_rupat_utara.jpg';
    }
    if (nama == 'Pantai Lapin') {
      return 'assets/wisata/pantai_lapin.jpg';
    }
    if (nama == 'Hutan Wisata Dumai') {
      return 'assets/wisata/hutan_wisata_dumai.jpg';
    }
    if (nama == 'Jembatan Tengku Agung Sultanah Latifah') {
      return 'assets/wisata/jembatan_siak.jpg';
    }
    if (nama == 'Tangsi Belanda') {
      return 'assets/wisata/tangsi_belanda.jpg';
    }
    if (nama == 'Pulau Jemur') {
      return 'assets/wisata/pulau_jemur.jpg';
    }
    if (nama == 'Ombak Bono Teluk Meranti') {
      return 'assets/wisata/bono.jpg';
    }
    if (nama == 'Air Terjun Aek Martua') {
      return 'assets/wisata/aek_martua.jpg';
    }
    return null;
  }

  String? get _fotoSpesifik {
    if (nama == 'Masjid Agung An-Nur') {
      return 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/41/Kite_flying_in_front_of_Masjid_Agung_An-Nur.JPG/960px-Kite_flying_in_front_of_Masjid_Agung_An-Nur.JPG';
    }
    if (nama == 'Museum Sang Nila Utama') {
      return 'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/01/Museum_Sang_Nila_Utama.jpg/960px-Museum_Sang_Nila_Utama.jpg';
    }
    if (nama == 'Candi Muara Takus') {
      return 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/4e/Candi_Muara_Takus_%281%29.jpg/960px-Candi_Muara_Takus_%281%29.jpg';
    }
    if (nama == 'Istana Siak Asserayah Hasyimiah') {
      return 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/89/Istana_Kerajaan_Siak_%282%29.jpg/960px-Istana_Kerajaan_Siak_%282%29.jpg';
    }
    if (nama == 'Danau Raja') {
      return 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/67/Danau_Raja_Rengat_-_panoramio.jpg/960px-Danau_Raja_Rengat_-_panoramio.jpg';
    }
    if (nama == 'Festival Bakar Tongkang') {
      return 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/ba/Bakar_tongkang_prosesi.jpg/960px-Bakar_tongkang_prosesi.jpg';
    }
    if (nama == 'Pantai Selat Baru') {
      return 'https://upload.wikimedia.org/wikipedia/commons/2/28/Pantai_selat_baru.jpg';
    }
    if (nama == 'Tangsi Belanda') {
      return 'https://upload.wikimedia.org/wikipedia/commons/c/c5/Tangsi_Belanda_%281%29.jpg';
    }
    if (nama == 'Ulu Kasok') {
      return 'https://upload.wikimedia.org/wikipedia/commons/0/0e/Senja_di_Ulu_Kasok_Kampar.png';
    }
    if (nama == 'Bandar Bakau Dumai') {
      return 'https://upload.wikimedia.org/wikipedia/commons/5/55/Bandar_Bakau.jpg';
    }
    if (nama == 'Taman Nasional Tesso Nilo') {
      return 'https://upload.wikimedia.org/wikipedia/commons/d/d7/Sunset_at_Tesso_Nilo_National_Park.JPG';
    }
    if (nama == 'Taman Nasional Bukit Tigapuluh') {
      return 'https://upload.wikimedia.org/wikipedia/commons/2/2d/Perbandingan_pohon_dengan_manusia_di_hutan_Taman_Nasional_Bukit_Tigapuluh%2C_Jambi.jpg';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final fotoSpesifik = _fotoSpesifik;
    final fotoAset = _fotoAset;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => onBuka(tautanPetaLokasi('$nama, ${wilayah.nama}, Riau')),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (fotoAset != null)
              Image.asset(
                fotoAset,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
                errorBuilder: (_, _, _) => const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFEAF2FF), Color(0xFFF7F9FC)],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      size: 42,
                      color: Warna.primary,
                    ),
                  ),
                ),
              )
            else if (fotoSpesifik == null)
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFEAF2FF), Color(0xFFF7F9FC)],
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.landscape_rounded,
                    size: 42,
                    color: Warna.primary,
                  ),
                ),
              )
            else
              Image.network(
                fotoSpesifik,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
                errorBuilder: (_, _, _) => const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFEAF2FF), Color(0xFFF7F9FC)],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      size: 42,
                      color: Warna.primary,
                    ),
                  ),
                ),
              ),
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.92),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_outward_rounded,
                  size: 18,
                  color: Warna.primary,
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xE6173361),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.22),
                  ),
                ),
                child: Text(
                  nama,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoWilayah extends StatelessWidget {
  const _InfoWilayah({required this.kabKota});
  final KabKota kabKota;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                _IkonBadge(
                  icon: Icons.info_rounded,
                  backgroundColor: Color(0xFFEAF2FF),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tentang wilayah',
                        style: TextStyle(
                          color: Warna.lautTua,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Informasi lokasi utama',
                        style: TextStyle(color: Warna.muted, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _InfoBar(
              icon: Icons.location_city_rounded,
              label: 'Ibu kota',
              value: kabKota.ibukota,
            ),
            const Divider(height: 24),
            _InfoBar(
              icon: Icons.place_outlined,
              label: 'Koordinat',
              value: '${kabKota.lat}, ${kabKota.lon}',
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoBar extends StatelessWidget {
  const _InfoBar({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label, value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _IkonBadge(icon: icon),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Warna.muted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _IkonBadge extends StatelessWidget {
  const _IkonBadge({
    required this.icon,
    this.size = 44,
    this.backgroundColor = const Color(0xFFEAF2FF),
    this.foregroundColor = Warna.laut,
  });

  final IconData icon;
  final double size;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      alignment: Alignment.center,
      child: Icon(icon, color: foregroundColor, size: size * 0.5),
    );
  }
}

class _PetaDetail extends StatelessWidget {
  const _PetaDetail({required this.kabKota});
  final KabKota kabKota;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                _IkonBadge(
                  icon: Icons.map_rounded,
                  backgroundColor: Color(0xFFE8F7F1),
                  foregroundColor: Color(0xFF14805E),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Peta wilayah',
                        style: TextStyle(
                          color: Warna.lautTua,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Lokasi dan area sekitar',
                        style: TextStyle(color: Warna.muted, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 290, child: PetaWilayah(daftar: [kabKota])),
        ],
      ),
    );
  }
}
