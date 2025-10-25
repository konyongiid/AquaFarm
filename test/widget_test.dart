import 'package:flutter_test/flutter_test.dart';
import 'package:uts_project/main.dart';

void main() {
  testWidgets('Aplikasi memiliki tiga tab navigasi utama', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const UTSProjectApp());

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Riwayat'), findsOneWidget);
    expect(find.text('Pengaturan'), findsOneWidget);
  });
}
