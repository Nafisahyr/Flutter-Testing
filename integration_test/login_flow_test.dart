import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_testing/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Alur login sukses', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextFormField).at(0), 'user@gmail.com');
    await tester.enterText(find.byType(TextFormField).at(1), '123456');

    await tester.tap(find.text('Masuk'));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Login berhasil!'), findsOneWidget);
  });

  testWidgets('Alur login gagal', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextFormField).at(0), 'salah@mail.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'abcdef');

    await tester.tap(find.text('Masuk'));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Email atau password salah.'), findsOneWidget);
  });
}
