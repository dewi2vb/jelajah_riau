import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_riau/models/cuaca.dart';

void main() {
  test('respons cuaca OpenWeatherMap diparsing menjadi data aplikasi', () {
    final cuaca = Cuaca.fromJson({
      'main': {'temp': 31.15, 'humidity': 78},
      'weather': [
        {'description': 'awan mendung', 'icon': '04d'},
      ],
      'wind': {'speed': 2.4},
    });

    expect(cuaca.suhu, 31.15);
    expect(cuaca.deskripsi, 'awan mendung');
    expect(cuaca.ikon, '04d');
    expect(cuaca.kelembapan, 78);
    expect(cuaca.kecepatanAngin, 2.4);
  });
}
