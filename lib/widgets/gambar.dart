import 'package:flutter/material.dart';

import '../theme/tema.dart';

// Foto asli dari Wikimedia Commons (nama wilayah -> nama file)
const _foto = {
  'Pekanbaru': 'Pekanbaru 2019.jpg',
  'Dumai': "Dumai Major's Office.jpg",
  'Bengkalis': 'Bandar Sri Laksemana.jpg',
  'Siak': 'Istana Kerajaan Siak (2).jpg',
  'Kampar': 'Candi Muara Takus (1).jpg',
  'Pelalawan': 'Istana Sayap 2.jpg',
  'Rokan Hulu': 'Bukit Barisan di Rokan Hulu - panoramio.jpg',
  'Kuantan Singingi': 'Culture Pacu Jalur Kuansing.jpg',
  'Rokan Hilir': 'Bakar tongkang prosesi.jpg',
  'Indragiri Hulu': 'Danau Raja Rengat - panoramio.jpg',
  'Indragiri Hilir':
      'Tembilahan, Indragiri Hilir Regency, Riau, Indonesia - panoramio.jpg',
  'Kepulauan Meranti': 'Perang air di kepulauan meranti.jpg',
};

const _urlFoto = {
  'Pekanbaru':
      'https://upload.wikimedia.org/wikipedia/commons/1/1b/Pekanbaru_2019.jpg',
  'Dumai': 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/34/Dumai_Major%27s_Office.jpg/960px-Dumai_Major%27s_Office.jpg',
  'Bengkalis': 'https://upload.wikimedia.org/wikipedia/commons/d/de/Bandar_Sri_Laksemana.jpg',
  'Siak': 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/89/Istana_Kerajaan_Siak_%282%29.jpg/960px-Istana_Kerajaan_Siak_%282%29.jpg',
  'Kampar': 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/4e/Candi_Muara_Takus_%281%29.jpg/960px-Candi_Muara_Takus_%281%29.jpg',
  'Pelalawan': 'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/22/Istana_Sayap_2.jpg/960px-Istana_Sayap_2.jpg',
  'Rokan Hulu': 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/fa/Bukit_Barisan_di_Rokan_Hulu_-_panoramio.jpg/960px-Bukit_Barisan_di_Rokan_Hulu_-_panoramio.jpg',
  'Kuantan Singingi': 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/fd/Culture_Pacu_Jalur_Kuansing.jpg/960px-Culture_Pacu_Jalur_Kuansing.jpg',
  'Rokan Hilir': 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/ba/Bakar_tongkang_prosesi.jpg/960px-Bakar_tongkang_prosesi.jpg',
  'Indragiri Hulu': 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/67/Danau_Raja_Rengat_-_panoramio.jpg/960px-Danau_Raja_Rengat_-_panoramio.jpg',
  'Indragiri Hilir': 'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/cb/Tembilahan%2C_Indragiri_Hilir_Regency%2C_Riau%2C_Indonesia_-_panoramio.jpg/960px-Tembilahan%2C_Indragiri_Hilir_Regency%2C_Riau%2C_Indonesia_-_panoramio.jpg',
  'Kepulauan Meranti': 'https://upload.wikimedia.org/wikipedia/commons/5/53/Perang_air_di_kepulauan_meranti.jpg',
};

// Halaman sumber, berisi nama fotografer dan lisensi
Uri? sumberFoto(String nama) {
  final file = _foto[nama];
  if (file == null) return null;
  return Uri.https(
    'commons.wikimedia.org',
    '/wiki/File:${file.replaceAll(' ', '_')}',
  );
}

class FotoWilayah extends StatelessWidget {
  const FotoWilayah(this.nama, {super.key, this.width, this.height});

  final String nama;
  final double? width, height;

  // Tampil bila belum ada foto atau gagal dimuat
  Widget _kosong() => Container(
    width: width,
    height: height,
    decoration: const BoxDecoration(gradient: Warna.gradasi),
    child: const Icon(Icons.photo_camera, color: Colors.white70),
  );

  @override
  Widget build(BuildContext context) {
    final url = _urlFoto[nama];
    if (url == null) return _kosong();
    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.high,
      errorBuilder: (_, _, _) => _kosong(),
    );
  }
}
