import 'package:flutter/material.dart';

import '../models/kab_kota.dart';
import '../screens/detail_screen.dart';
import '../theme/tema.dart';
import 'gambar.dart';

class KabKotaCard extends StatelessWidget {
  const KabKotaCard({super.key, required this.kabKota});

  final KabKota kabKota;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailScreen(kabKota: kabKota)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: FotoWilayah(kabKota.nama, width: 68, height: 64),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      kabKota.nama,
                      style: const TextStyle(
                        color: Warna.navy,
                        fontSize: 16,
                        height: 1.2,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${kabKota.jenis}  •  Ibu kota ${kabKota.ibukota}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Warna.muted,
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: Color(0xFF8793A4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
