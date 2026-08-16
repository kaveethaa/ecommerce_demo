import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_bar.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: product.color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(product.icon, color: product.color, size: 80),
                    ),
                    const SizedBox(height: 20),
                    Text(product.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text(product.unit, style: const TextStyle(color: AppColors.textMuted, fontSize: 14)),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber.shade600, size: 18),
                        const SizedBox(width: 4),
                        Text('${product.rating}', style: const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(width: 6),
                        const Text('· Rated by local customers', style: TextStyle(color: AppColors.textMuted, fontSize: 12.5)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Text('₹${product.price.toStringAsFixed(0)}',
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
                        if (product.mrp != null) ...[
                          const SizedBox(width: 10),
                          Text(
                            '₹${product.mrp!.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 16,
                              color: AppColors.textMuted,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.danger.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '${product.discountPercent}% OFF',
                              style: const TextStyle(color: AppColors.danger, fontWeight: FontWeight.w700, fontSize: 12),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.inStock ? 'In stock · Delivered fresh in ~30 mins' : 'Currently out of stock',
                      style: TextStyle(
                        color: product.inStock ? AppColors.success : AppColors.danger,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text('About this product', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                    const SizedBox(height: 6),
                    Text(
                      'Sourced fresh and quality-checked before dispatch. ${product.name} is packed '
                      'in hygienic conditions and delivered straight to your doorstep within the estimated '
                      'delivery window for your area.',
                      style: const TextStyle(color: AppColors.textMuted, fontSize: 13.5, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: _AddToCartBar(product: product),
            ),
            const CartBar(),
          ],
        ),
      ),
    );
  }
}

class _AddToCartBar extends StatelessWidget {
  final Product product;
  const _AddToCartBar({required this.product});

  @override
  Widget build(BuildContext context) {
    final qty = context.select<CartProvider, int>((c) => c.qtyOf(product.id));
    final cart = context.read<CartProvider>();

    if (!product.inStock) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: null,
          child: const Text('Out of Stock'),
        ),
      );
    }

    if (qty == 0) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => cart.add(product),
          child: const Text('Add to Cart'),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(onPressed: () => cart.remove(product), icon: const Icon(Icons.remove, color: Colors.white)),
          Text('$qty', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
          IconButton(onPressed: () => cart.add(product), icon: const Icon(Icons.add, color: Colors.white)),
        ],
      ),
    );
  }
}
