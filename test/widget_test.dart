import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:house_of_bridal/data_store.dart';
import 'package:house_of_bridal/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await BridalStore.instance.init();
  });

  testWidgets('House of Bridal dashboard opens', (tester) async {
    await tester.pumpWidget(const HouseOfBridalApp());
    await tester.pumpAndSettle();
    expect(find.text('HOUSE OF BRIDAL'), findsOneWidget);
    expect(find.text('Business at a glance'), findsOneWidget);
    expect(find.text('Quick actions'), findsOneWidget);
  });

  testWidgets('all main business sections are reachable', (tester) async {
    await tester.pumpWidget(const HouseOfBridalApp());
    await tester.tap(find.text('Stock'));
    await tester.pumpAndSettle();
    expect(find.text('Inventory'), findsWidgets);
    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();
    expect(find.text('Bookings'), findsWidgets);
    await tester.tap(find.text('Clients'));
    await tester.pumpAndSettle();
    expect(find.text('Customers'), findsWidgets);
    await tester.tap(find.text('Accounts'));
    await tester.pumpAndSettle();
    expect(find.text('Accounts'), findsWidgets);
  });
}