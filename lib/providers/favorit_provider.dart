import 'package:flutter/foundation.dart';

import '../data/db_helper.dart';

class FavoritProvider extends ChangeNotifier {
  final Set<int> _id = {};

  int get jumlah => _id.length;
  bool isFavorit(int id) => _id.contains(id);

  Future<void> muat() async {
    _id.addAll(await DbHelper.semuaId());
    notifyListeners();
  }

  Future<void> toggle(int id) async {
    // Tampilan diubah dulu agar tap cepat tetap konsisten
    final hapus = _id.remove(id);
    if (!hapus) _id.add(id);
    notifyListeners();
    await (hapus ? DbHelper.hapus(id) : DbHelper.tambah(id));
  }
}
