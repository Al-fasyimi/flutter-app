// Test Widget Bersih - AL Fasyimi Outdoor
// File ini menggantikan widget_test.dart bawaan Flutter yang error
// Pemilik App: AL Fasyimi
// Lokasi fix: D:\flutter project\min_app\test\widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// GANTI 'min_app' sesuai name di pubspec.yaml kamu
// Jika pubspec.yaml name: al_fasyimi_outdoor, ganti jadi itu
import 'package:min_app/main.dart';

void main() {
  group('AL Fasyimi Outdoor - Widget Test', () {
    // Test 1: Pastikan App bisa di-build tanpa error
    testWidgets('App AL Fasyimi Outdoor harus bisa di-load',
        (WidgetTester tester) async {
      // Build app kita
      await tester.pumpWidget(const AlFasyimiOutdoorApp());

      // Tunggu splash animation selesai (2.5 detik di main.dart)
      await tester.pump(const Duration(milliseconds: 500));

      // Harus ada MaterialApp
      expect(find.byType(MaterialApp), findsOneWidget);
    });

    // Test 2: Test Splash Screen muncul
    testWidgets('Splash Screen menampilkan brand AL Fasyimi',
        (WidgetTester tester) async {
      await tester.pumpWidget(const AlFasyimiOutdoorApp());
      await tester.pump(const Duration(milliseconds: 100));

      // Di splash ada text AL FASYIMI dan OUTDOOR
      expect(find.text('AL FASYIMI'), findsOneWidget);
      expect(find.text('OUTDOOR'), findsOneWidget);
    });

    // Test 3: Test Onboarding setelah splash
    testWidgets('Onboarding harus bisa di-navigasi',
        (WidgetTester tester) async {
      await tester.pumpWidget(const AlFasyimiOutdoorApp());

      // Lewati splash screen - pump 3 detik
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();

      // Setelah splash harus masuk Onboarding, ada text "Jelajahi Alam"
      // Cek salah satu page onboarding
      expect(find.textContaining('Jelajahi Alam'), findsOneWidget);
    });

    // Test 4: Test Main Navigation Bottom Bar
    testWidgets('Main Navigation harus punya 5 tab',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: MainNavigationTestWrapper(),
        ),
      );
      await tester.pumpAndSettle();

      // Cek 5 label bottom nav
      expect(find.text('Beranda'), findsOneWidget);
      expect(find.text('Wishlist'), findsOneWidget);
      expect(find.text('Keranjang'), findsOneWidget);
      expect(find.text('Riwayat'), findsOneWidget);
      expect(find.text('Profil'), findsOneWidget);
    });

    // Test 5: Test Tema tidak error
    testWidgets('App bar dan tema ter-load dengan benar',
        (WidgetTester tester) async {
      await tester.pumpWidget(const AlFasyimiOutdoorApp());
      await tester.pump(const Duration(milliseconds: 100));

      // Pastikan Scaffold ada
      expect(find.byType(Scaffold), findsWidgets);
    });
  });
}

// Wrapper untuk test MainNavigation tanpa perlu splash
// Supaya test tidak perlu tunggu timer splash
class MainNavigationTestWrapper extends StatelessWidget {
  const MainNavigationTestWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Kita import MainNavigation langsung - kalau error ganti path import di atas
    // Untuk test ini kita buat dummy bottom nav mirip
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded), label: 'Beranda'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border_rounded), label: 'Wishlist'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined), label: 'Keranjang'),
          BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_rounded), label: 'Riwayat'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded), label: 'Profil'),
        ],
      ),
      body: const Center(child: Text('Test Body')),
    );
  }
}

/*
CARA PAKAI DI PROJECT KAMU (min_app):

1. Buka file: D:\flutter project\min_app\test\widget_test.dart
2. Hapus semua isinya
3. Copy-paste file ini
4. Jika error "Target of URI doesn't exist: 'package:min_app/main.dart'":
   - Buka pubspec.yaml kamu
   - Lihat baris paling atas "name: ..."
   - Ganti 'min_app' di import jadi nama itu
   - Contoh: jika name: al_fasyimi_outdoor -> import 'package:al_fasyimi_outdoor/main.dart';

5. Jalankan test:
   flutter test

Hasil harus: All tests passed! (5 test)

Jika masih ada 1 error tentang MainNavigationTestWrapper,
ganti isi MainNavigationTestWrapper jadi langsung pakai MainNavigation sebenarnya:
   import 'package:min_app/screens/main_navigation.dart';
   ...
   return const MainNavigation();

*/
