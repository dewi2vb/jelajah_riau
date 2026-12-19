import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_riau/data/kab_kota_data.dart';
import 'package:jelajah_riau/data/wilayah_lanjutan.dart';
import 'package:jelajah_riau/widgets/gambar.dart';

void main() {
  test('semua 12 wilayah memiliki kecamatan dan rekomendasi wisata', () {
    expect(
      informasiWilayah.keys.toSet(),
      daftarKabKota.map((w) => w.nama).toSet(),
    );
    for (final informasi in informasiWilayah.values) {
      expect(informasi.kecamatan, isNotEmpty);
      expect(informasi.wisata, isNotEmpty);
    }
    expect(
      informasiWilayah.values.fold<int>(
        0,
        (total, informasi) => total + informasi.kecamatan.length,
      ),
      172,
    );
  });

  test('semua wilayah memiliki foto untuk kartu beranda', () {
    for (final wilayah in daftarKabKota) {
      expect(sumberFoto(wilayah.nama), isNotNull, reason: wilayah.nama);
    }
  });
}
