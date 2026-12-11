import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tugasp9/app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows the name form when no name is saved', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Siapa nama Anda?'), findsOneWidget);
    expect(find.text('Masukkan Nama Anda'), findsOneWidget);
  });

  testWidgets('rejects an empty name and saves a non-empty name', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan Nama'));
    await tester.pumpAndSettle();
    expect(find.text('Nama tidak boleh kosong.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '  Andi  ');
    await tester.tap(find.text('Simpan Nama'));
    await tester.pumpAndSettle();

    expect(find.text('Andi!'), findsOneWidget);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('user_name'), 'Andi');
  });

  testWidgets('edited name persists after rebuilding and can be deleted', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Andi');
    await tester.tap(find.text('Simpan Nama'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Edit Nama'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Budi');
    await tester.tap(find.text('Simpan Nama'));
    await tester.pumpAndSettle();

    expect(find.text('Budi!'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Budi!'), findsOneWidget);

    await tester.tap(find.text('Hapus Nama / Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Siapa nama Anda?'), findsOneWidget);

    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('user_name'), isNull);
  });
}
