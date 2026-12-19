import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/cuaca.dart';

const _key = String.fromEnvironment(
  'OWM_API_KEY',
  defaultValue: '2bac58a967c7eb6ae6560a6500c529bc',
);

Future<Cuaca> ambilCuaca(double lat, double lon) async {
  if (_key.trim().isEmpty || _key.trim() == 'isi_key_kalian') {
    throw Exception('API key belum diatur');
  }
  final uri = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
    'lat': '$lat',
    'lon': '$lon',
    'appid': _key,
    'units': 'metric',
    'lang': 'id',
  });
  Object? errorTerakhir;
  for (var percobaan = 1; percobaan <= 2; percobaan++) {
    try {
      final res = await http.get(uri).timeout(const Duration(seconds: 15));
      if (res.statusCode == 401) {
        throw Exception('API key salah atau belum aktif');
      }
      if (res.statusCode != 200) {
        throw Exception('Gagal memuat cuaca (${res.statusCode})');
      }
      return Cuaca.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
    } catch (error) {
      errorTerakhir = error;
      if (percobaan < 2) {
        await Future<void>.delayed(const Duration(milliseconds: 700));
      }
    }
  }
  throw errorTerakhir ?? Exception('Cuaca gagal dimuat');
}
