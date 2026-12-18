import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:navigasi_flutter_707012400023/main.dart';

void main() {
  testWidgets('Pengujian alur navigasi aplikasi praktikum', (
    WidgetTester tester,
  ) async {
    // Bangun aplikasi dan picu satu frame
    await tester.pumpWidget(const AplikasiNavigasi());
    await tester.pumpAndSettle();

    // Verifikasi berada di halaman Beranda
    expect(find.text('Buka Detail lewat Named Route'), findsOneWidget);
    expect(find.text('Uji Route Salah'), findsOneWidget);

    // Ketuk tombol destinasi Jadwal pada NavigationBar
    await tester.tap(find.byIcon(Icons.calendar_month_outlined));
    await tester.pumpAndSettle();

    // Verifikasi berada di halaman Jadwal (menampilkan TabBar hari)
    expect(find.text('Senin'), findsOneWidget);
    expect(find.text('Rabu'), findsOneWidget);
    expect(find.text('Jumat'), findsOneWidget);

    // Ketuk tombol destinasi Profil pada NavigationBar
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();

    // Verifikasi berada di halaman Profil
    expect(find.text('Ghazy Nabil Alghfari'), findsOneWidget);
    expect(find.text('Buka Halaman Catatan'), findsOneWidget);
  });
}
