import '../models/kab_kota.dart';

Uri tautanPetaLokasi(String query) =>
    Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': query});

Uri tautanPetaWilayah(KabKota wilayah) =>
    tautanPetaLokasi('${wilayah.namaLengkap}, Riau');

Uri tautanArahWilayah(KabKota wilayah) => Uri.https(
  'www.google.com',
  '/maps/dir/',
  {'api': '1', 'destination': '${wilayah.lat},${wilayah.lon}'},
);

String teksBagikanWilayah(KabKota wilayah) =>
    '${wilayah.namaLengkap} - Jelajah Riau\n'
    '${wilayah.deskripsi}\n'
    '${tautanPetaWilayah(wilayah)}';
