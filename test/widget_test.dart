import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:house_of_bridal/main.dart';

void main() {
  testWidgets('House of Bridal dashboard loads', (tester) async {
    await tester.pumpWidget(const HouseOfBridalApp());

    expect(find.text('HOUSE OF BRIDAL'), findsOneWidget);
    expect(find.text('Your business at a glance'), findsOneWidget);
  });
}
