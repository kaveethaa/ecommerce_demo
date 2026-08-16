import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';

class CartScreen extends StatelessWidget {
  /// If provided (used when this screen is a bottom-nav tab, with no route
  /// to pop back to), this runs instead of Navigator.pop for "Start Shopping"
  /// and after a successful mock checkout.
  final VoidCallback? onShopNow;

  const CartScreen({super.key, this.onShopNow});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final items = cart.items;

    return Scaffold(
      appBar: AppBar(title: const Text('My Cart')),
      body: items.isEmpty
          ? _EmptyCart(onShop: onShopNow ?? () => Navigator.of(context).pop())
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final product = items[index].key;
                      final qty = items[index].value;
                      return Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 56,
                              width: 56,
                              decoration: BoxDecoration(
                                color: product.color.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(product.icon, color: product.color),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(product.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                                  Text(product.unit, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                                  const SizedBox(height: 4),
                                  Text('₹${(product.price * qty).toStringAsFixed(0)}',
                                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  InkWell(
                                    onTap: () => cart.remove(product),
                                    child: const Padding(
                                      padding: EdgeInsets.all(8),
                                      child: Icon(Icons.remove, color: Colors.white, size: 16),
                                    ),
                                  ),
                                  Text('$qty', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                                  InkWell(
                                    onTap: () => cart.add(product),
                                    child: const Padding(
                                      padding: EdgeInsets.all(8),
                                      child: Icon(Icons.add, color: Colors.white, size: 16),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                _BillSummary(cart: cart, onDone: onShopNow),
              ],
            ),
    );
  }
}

class _BillSummary extends StatelessWidget {
  final CartProvider cart;
  final VoidCallback? onDone;
  const _BillSummary({required this.cart, this.onDone});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12, offset: const Offset(0, -4))],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _row('Subtotal', '₹${cart.subtotal.toStringAsFixed(0)}'),
            const SizedBox(height: 4),
            _row(
              'Delivery Fee',
              cart.effectiveDeliveryFee == 0 ? 'FREE' : '₹${cart.effectiveDeliveryFee.toStringAsFixed(0)}',
              valueColor: cart.effectiveDeliveryFee == 0 ? AppColors.success : null,
            ),
            if (cart.subtotal < CartProvider.freeDeliveryThreshold && cart.subtotal > 0) ...[
              const SizedBox(height: 4),
              Text(
                'Add ₹${(CartProvider.freeDeliveryThreshold - cart.subtotal).toStringAsFixed(0)} more for free delivery',
                style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted),
              ),
            ],
            const Divider(height: 20),
            _row('Total', '₹${cart.grandTotal.toStringAsFixed(0)}', bold: true),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _showCheckoutSheet(context, onDone),
                child: const Text('Proceed to Checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false, Color? valueColor}) {
    final style = TextStyle(
      fontSize: bold ? 16 : 13.5,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
      color: valueColor ?? AppColors.textDark,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: bold ? 16 : 13.5, fontWeight: bold ? FontWeight.w700 : FontWeight.w400, color: AppColors.textMuted.withValues(alpha: bold ? 1 : 0.9))),
        Text(value, style: style),
      ],
    );
  }

  void _showCheckoutSheet(BuildContext context, VoidCallback? onDone) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: AppColors.success, size: 56),
            const SizedBox(height: 12),
            const Text('Order placed! (mock)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            const Text(
              'This is a demo checkout — no real order was placed or payment taken.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  cart.clear();
                  Navigator.of(ctx).pop();
                  if (onDone != null) {
                    onDone();
                  } else {
                    Navigator.of(context).popUntil((r) => r.isFirst);
                  }
                },
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  final VoidCallback onShop;
  const _EmptyCart({required this.onShop});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 72, color: Colors.grey.shade400),
          const SizedBox(height: 12),
          const Text('Your cart is empty', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          const Text('Add items to get started', style: TextStyle(color: AppColors.textMuted)),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onShop, child: const Text('Start Shopping')),
        ],
      ),
    );
  }
}
