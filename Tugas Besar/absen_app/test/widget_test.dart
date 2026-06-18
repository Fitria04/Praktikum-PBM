import 'package:flutter_test/flutter_test.dart';

import 'package:absen_app/main.dart';

void main() {
  testWidgets('Halaman awal e-Absensi tampil', (WidgetTester tester) async {
    await tester.pumpWidget(const EAbsensiApp());

    await tester.pumpAndSettle();

    expect(find.text('e-Absensi Les'), findsWidgets);
    expect(find.text('PRESENSI'), findsOneWidget);
    expect(find.text('Selanjutnya'), findsOneWidget);
  });
}