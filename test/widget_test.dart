import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:module_12_assignment/data/local_products.dart';
import 'package:module_12_assignment/main.dart';
import 'package:module_12_assignment/providers/cart_provider.dart';

void main() {
  group('CartProvider unit tests', () {
    test('calculates subtotal, 10% discount above 2000, and final total', () {
      final cart = CartProvider();

      cart.addToCart(localProducts[0]);
      expect(cart.totalItems, 1);
      expect(cart.subtotal, 1000);
      expect(cart.discount, 0);
      expect(cart.finalTotal, 1000);

      cart.addToCart(localProducts[4]);
      expect(cart.totalItems, 2);
      expect(cart.subtotal, 2200);
      expect(cart.discount, 220);
      expect(cart.finalTotal, 1980);

      cart.increaseQuantity(localProducts[0].id);
      expect(cart.getQuantity(localProducts[0].id), 2);
      cart.decreaseQuantity(localProducts[0].id);
      expect(cart.getQuantity(localProducts[0].id), 1);

      cart.removeFromCart(localProducts[4].id);
      expect(cart.getQuantity(localProducts[4].id), 0);

      cart.clearCart();
      expect(cart.isEmpty, isTrue);
      expect(cart.totalItems, 0);
    });

    test('does not apply discount when subtotal is exactly 2000', () {
      final cart = CartProvider();
      cart.addToCart(localProducts[2]);

      expect(cart.subtotal, 2000);
      expect(cart.discount, 0);
      expect(cart.finalTotal, 2000);
    });
  });

  group('Product Cart App widget tests', () {
    testWidgets('adds product, updates badge, manages cart, and shows empty state',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      expect(localProducts.length, greaterThanOrEqualTo(6));
      expect(find.text('Product Store'), findsOneWidget);
      expect(find.text('0'), findsOneWidget);

      await tester.tap(find.text('Add to Cart').first);
      await tester.pump();
      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
      await tester.pumpAndSettle();

      expect(find.text('My Cart'), findsOneWidget);
      expect(find.text('Wireless Headphones'), findsOneWidget);
      expect(find.text('Total Items'), findsOneWidget);
      expect(find.text('Subtotal'), findsOneWidget);
      expect(find.text('Final Total'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.add_circle_outline));
      await tester.pump();
      await tester.tap(find.byIcon(Icons.add_circle_outline));
      await tester.pump();

      expect(find.text('৳3000'), findsWidgets);
      expect(find.text('-৳300'), findsOneWidget);
      expect(find.text('৳2700'), findsOneWidget);

      await tester.tap(find.text('Clear Cart'));
      await tester.pump();

      expect(find.text('Your cart is empty'), findsOneWidget);
      expect(find.text('Back to Products'), findsOneWidget);

      await tester.tap(find.text('Back to Products'));
      await tester.pumpAndSettle();
      expect(find.text('Product Store'), findsOneWidget);
    });

    testWidgets('filters products by search query and category chip',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.tap(find.widgetWithText(ChoiceChip, 'Electronics'));
      await tester.pump();
      expect(find.text('Wireless Headphones'), findsOneWidget);
      expect(find.text('Smart Watch'), findsOneWidget);
      expect(find.text('Cotton T-Shirt'), findsNothing);

      await tester.enterText(find.byType(TextField), 'Watch');
      await tester.pump();
      expect(find.text('Smart Watch'), findsOneWidget);
      expect(find.text('Wireless Headphones'), findsNothing);
    });
  });
}
