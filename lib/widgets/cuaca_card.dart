import 'package:flutter/material.dart';

import '../models/cuaca.dart';
import '../services/cuaca_service.dart';
import '../theme/tema.dart';

class CuacaCard extends StatefulWidget {
  const CuacaCard({super.key, required this.lat, required this.lon});

  final double lat, lon;

  @override
  State<CuacaCard> createState() => _CuacaCardState();
}

class _CuacaCardState extends State<CuacaCard> {
  late Future<Cuaca> _cuaca;

  @override
  void initState() {
    super.initState();
    _cuaca = ambilCuaca(widget.lat, widget.lon);
  }

  void _ulang() => setState(() {
    _cuaca = ambilCuaca(widget.lat, widget.lon);
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: FutureBuilder<Cuaca>(
        future: _cuaca,
        builder: (context, s) {
          if (s.connectionState != ConnectionState.done) {
            return Padding(
              padding: EdgeInsets.all(16),
              child: Center(
                child: Semantics(
                  liveRegion: true,
                  label: 'Memuat informasi cuaca',
                  child: const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
            );
          }
          if (s.hasError) {
            final error = s.error.toString();
            final apiKeyBelumDiatur = error.contains('API key belum diatur');
            final pesan = error.contains('API key')
                ? error.replaceFirst('Exception: ', '')
                : 'Cuaca gagal dimuat. Periksa koneksi internet.';
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(color: Colors.white),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3D6),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.cloud_off_rounded,
                      color: Color(0xFF9A6700),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          apiKeyBelumDiatur
                              ? 'Cuaca belum diaktifkan'
                              : 'Cuaca tidak tersedia',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          apiKeyBelumDiatur
                              ? 'Tambahkan API key OpenWeatherMap untuk melihat cuaca.'
                              : pesan,
                          style: const TextStyle(
                            color: Warna.muted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!apiKeyBelumDiatur)
                    IconButton(
                      tooltip: 'Coba lagi',
                      onPressed: _ulang,
                      icon: const Icon(Icons.refresh_rounded),
                    ),
                ],
              ),
            );
          }
          final c = s.data!;
          return Container(
            decoration: const BoxDecoration(color: Colors.white),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3D6),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Image.network(
                    'https://openweathermap.org/img/wn/${c.ikon}@2x.png',
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.cloud_outlined,
                      color: Warna.laut,
                      size: 38,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${c.suhu.round()}°C',
                        style: const TextStyle(
                          color: Warna.lautTua,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        c.deskripsi,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Lembap ${c.kelembapan}%  •  Angin ${c.kecepatanAngin} m/s',
                        style: const TextStyle(
                          color: Warna.muted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
