import 'package:flutter_test/flutter_test.dart';
import 'package:_3boxesgifts_mobile/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ThreeBoxesGiftsApp());
    expect(find.text('EXCEPTIONAL • CURATED • LUXURY'), findsOneWidget);
  });
}
