
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_complete/appProduct.dart';

void main() {
  testWidgets('Catalogue affiche les produits', (WidgetTester tester) async {
    await tester.pumpWidget(const AppProduct());

    expect(find.text('Product Catalog'), findsOneWidget);

    expect(
      find.text('Ordinateur Portable Asus'),
      findsOneWidget,
    );
  });
}
