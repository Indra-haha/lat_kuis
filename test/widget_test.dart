import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lat_kuis/main.dart';

void main() {
  testWidgets('login -> home -> detail -> profile -> logout', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Selamat Datang'), findsOneWidget);

    await tester.tap(find.text('Masuk'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('List Produk'), findsOneWidget);
    expect(find.text('Mie Gacoan'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.text('Mie Gacoan'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Produk'), findsOneWidget);
    expect(find.text('Rp 12.000'), findsOneWidget);
    expect(find.text('Deskripsi'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Jokowi'), findsOneWidget);
    expect(find.text('user@email.com'), findsOneWidget);

    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Logout'));
    await tester.pumpAndSettle();

    expect(find.text('Selamat Datang'), findsOneWidget);
  });

  testWidgets('login gagal menampilkan pesan error', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'salah@email.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'salahsalah',
    );
    await tester.tap(find.text('Masuk'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('Email atau password salah'), findsOneWidget);
    expect(find.text('List Produk'), findsNothing);
  });
}
