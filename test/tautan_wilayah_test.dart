import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_riau/data/kab_kota_data.dart';
import 'package:jelajah_riau/utils/tautan_wilayah.dart';

void main() {
  final siak = daftarKabKota.firstWhere((wilayah) => wilayah.nama == 'Siak');

  test('tautan arah menggunakan koordinat wilayah', () {
    final uri = tautanArahWilayah(siak);

    expect(uri.host, 'www.google.com');
    expect(uri.path, '/maps/dir/');
    expect(uri.queryParameters['api'], '1');
    expect(uri.queryParameters['destination'], '${siak.lat},${siak.lon}');
  });

  test('informasi yang dibagikan menyertakan deskripsi dan peta', () {
    final teks = teksBagikanWilayah(siak);

    expect(teks, contains(siak.namaLengkap));
    expect(teks, contains(siak.deskripsi));
    expect(teks, contains(tautanPetaWilayah(siak).toString()));
  });
}
