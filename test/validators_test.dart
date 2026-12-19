import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_riau/utils/validators.dart';

void main() {
  test('email', () {
    expect(validasiEmail(''), 'Email wajib diisi');
    expect(validasiEmail('budi'), 'Format email tidak valid');
    expect(validasiEmail('admin@jelajahriau.id '), isNull);
  });
  test('password, nama, konfirmasi', () {
    expect(validasiPassword('123'), 'Password minimal 6 karakter');
    expect(validasiNama('Al'), 'Nama minimal 3 karakter');
    expect(validasiKonfirmasi('a', 'b'), 'Konfirmasi password tidak sama');
  });
}
