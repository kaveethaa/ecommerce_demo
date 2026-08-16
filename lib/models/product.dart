import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final String unit; // e.g. "1 kg", "500 ml", "6 pcs"
  final double price;
  final double? mrp; // strike-through price, null if no discount
  final IconData icon;
  final Color color;
  final String categoryId;
  final bool inStock;
  final double rating;

  const Product({
    required this.id,
    required this.name,
    required this.unit,
    required this.price,
    required this.icon,
    required this.color,
    required this.categoryId,
    this.mrp,
    this.inStock = true,
    this.rating = 4.2,
  });

  int? get discountPercent {
    if (mrp == null || mrp! <= price) return null;
    return (((mrp! - price) / mrp!) * 100).round();
  }
}
