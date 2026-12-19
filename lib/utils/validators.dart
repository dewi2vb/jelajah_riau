String? validasiEmail(String? v) {
  final email = v?.trim() ?? '';
  if (email.isEmpty) return 'Email wajib diisi';
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
    return 'Format email tidak valid';
  }
  return null;
}

String? validasiPassword(String? v) =>
    (v == null || v.length < 6) ? 'Password minimal 6 karakter' : null;

String? validasiNama(String? v) =>
    (v == null || v.trim().length < 3) ? 'Nama minimal 3 karakter' : null;

String? validasiKonfirmasi(String? v, String password) =>
    v != password ? 'Konfirmasi password tidak sama' : null;
