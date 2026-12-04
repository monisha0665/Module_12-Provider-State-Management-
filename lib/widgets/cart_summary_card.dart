import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartSummaryCard extends StatelessWidget {
  const CartSummaryCard({super.key});

  String _formatAmount(double amount) {
    if (amount == amount.roundToDouble()) {
      return amount.toStringAsFixed(0);
    }
    return amount.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFEEF2FF),
                Color(0xFFFDF2F8),
              ],
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            border: const Border(
              top: BorderSide(color: Color(0xFFD8B4FE), width: 1.5),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6C63FF).withValues(alpha: 0.14),
                blurRadius: 12,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _SummaryRow(
                  label: 'Total Items',
                  value: '${cart.totalItems}',
                  valueColor: const Color(0xFF4F46E5),
                ),
                const SizedBox(height: 6),
                _SummaryRow(
                  label: 'Subtotal',
                  value: '৳${_formatAmount(cart.subtotal)}',
                ),
                const SizedBox(height: 6),
                _SummaryRow(
                  label: 'Discount (10% above ৳2000)',
                  value: cart.discount > 0
                      ? '-৳${_formatAmount(cart.discount)}'
                      : '৳0',
                  valueColor: cart.discount > 0
                      ? const Color(0xFF059669)
                      : Colors.grey.shade600,
                ),
                if (cart.discount == 0) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF8E1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFFFD54F)),
                    ),
                    child: const Text(
                      'Shop above ৳2000 to unlock a 10% discount.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFFB45309),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
                const Divider(height: 20, color: Color(0xFFD8B4FE)),
                _SummaryRow(
                  label: 'Final Total',
                  value: '৳${_formatAmount(cart.finalTotal)}',
                  isBold: true,
                  valueColor: const Color(0xFF5B4BDB),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: isBold ? 18 : 14,
      fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
      color: valueColor ?? const Color(0xFF1F2937),
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 18 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            color: const Color(0xFF374151),
          ),
        ),
        Text(value, style: style),
      ],
    );
  }
}
