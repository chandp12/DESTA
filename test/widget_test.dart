import 'package:flutter_test/flutter_test.dart';
import 'package:petshop_app/main.dart';

void main() {
  testWidgets('coffee shop app shows login screen', (tester) async {
    await tester.pumpWidget(const PetshopApp());
    await tester.pumpAndSettle();

    expect(find.text('Coffee Shop'), findsWidgets);
    expect(find.textContaining('Masuk'), findsAtLeastNWidgets(1));
  });
}
