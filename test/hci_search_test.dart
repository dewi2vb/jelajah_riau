import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_riau/screens/daftar_screen.dart';

void main() {
  testWidgets('pencarian kosong dapat dipulihkan lewat tombol hapus', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DaftarScreen()));

    final searchField = find.byType(TextField).first;
    await tester.enterText(searchField, 'wilayah tidak ada');
    await tester.pumpAndSettle();

    expect(find.text('Wilayah tidak ditemukan'), findsOneWidget);
    expect(find.byTooltip('Hapus pencarian'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus pencarian'));
    await tester.pumpAndSettle();

    expect(tester.widget<TextField>(searchField).controller!.text, isEmpty);
    expect(find.text('Wilayah tidak ditemukan'), findsNothing);
    expect(find.byTooltip('Hapus pencarian'), findsNothing);
  });
}
