import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/category.dart';
import '../widgets/cart_bar.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class CategoryProductsScreen extends StatelessWidget {
  final ProductCategory category;
  const CategoryProductsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final products = MockData.byCategory(category.id);

    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: products.isEmpty
                  ? const Center(child: Text('No products in this category yet'))
                  : GridView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: products.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.68,
                      ),
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return ProductCard(
                          product: product,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)),
                          ),
                        );
                      },
                    ),
            ),
            const CartBar(),
          ],
        ),
      ),
    );
  }
}
