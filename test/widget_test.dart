import 'package:flutter_test/flutter_test.dart';
import 'package:house_of_bridal/main.dart';

void main() {
  testWidgets('fresh House of Bridal app opens dashboard', (tester) async {
    await tester.pumpWidget(const HouseOfBridalApp());

    expect(find.text('HOUSE OF BRIDAL'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('TODAY\'S REVENUE'), findsOneWidget);
  });

  testWidgets('main business sections are available', (tester) async {
    await tester.pumpWidget(const HouseOfBridalApp());

    await tester.tap(find.text('Stock'));
    await tester.pumpAndSettle();
    expect(find.text('Inventory'), findsOneWidget);

    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();
    expect(find.text('Reservations, pickups and returns'), findsOneWidget);
  });
}
