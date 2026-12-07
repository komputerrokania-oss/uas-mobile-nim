
import 'package:flutter_test/flutter_test.dart';
import 'package:wisataku/main.dart';

void main() {
  testWidgets('WisataKu berhasil dijalankan', (WidgetTester tester) async {
    await tester.pumpWidget(const WisataKuApp());

    expect(find.byType(WisataKuApp), findsOneWidget);
  });
}
