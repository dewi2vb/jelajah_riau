import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/kab_kota.dart';
import '../theme/tema.dart';

// Peta OpenStreetMap dengan penanda untuk setiap kab/kota
class PetaWilayah extends StatelessWidget {
  const PetaWilayah({super.key, required this.daftar, this.onPilih});

  final List<KabKota> daftar;
  final ValueChanged<KabKota>? onPilih; // null = peta mini, tidak digeser

  @override
  Widget build(BuildContext context) {
    final satu = daftar.length == 1;
    return FlutterMap(
      options: MapOptions(
        initialCenter: satu
            ? LatLng(daftar.first.lat, daftar.first.lon)
            : const LatLng(0.6, 101.8),
        initialZoom: satu ? 12 : 7,
        interactionOptions: InteractionOptions(
          flags: onPilih == null ? InteractiveFlag.none : InteractiveFlag.all,
        ),
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.jelajah_riau',
        ),
        MarkerLayer(
          markers: [
            for (final k in daftar)
              Marker(
                point: LatLng(k.lat, k.lon),
                width: 48,
                height: 48,
                alignment: Alignment.topCenter,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  tooltip: k.namaLengkap,
                  onPressed: onPilih == null ? null : () => onPilih!(k),
                  icon: const Icon(
                    Icons.location_on,
                    size: 44,
                    color: Warna.marun,
                  ),
                ),
              ),
          ],
        ),
        ExpandableAttributionLayer(
          expandedBuilder: (context) =>
              const Text('OpenStreetMap contributors'),
        ),
      ],
    );
  }
}
