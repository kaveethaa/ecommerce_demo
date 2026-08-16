import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';

/// Mock "serviceability" map — mirrors KPN Fresh's zip-code based
/// delivery-area check (site shows "Delivery in 30 mins · Mylapore, Chennai").
class ServiceArea {
  final String zip;
  final String locality;
  final String city;
  final int etaMinutes;
  const ServiceArea({
    required this.zip,
    required this.locality,
    required this.city,
    required this.etaMinutes,
  });
}

class MockData {
  MockData._();

  static const List<ServiceArea> serviceableZips = [
    ServiceArea(zip: '600004', locality: 'Mylapore', city: 'Chennai', etaMinutes: 30),
    ServiceArea(zip: '600017', locality: 'T. Nagar', city: 'Chennai', etaMinutes: 25),
    ServiceArea(zip: '600020', locality: 'Adyar', city: 'Chennai', etaMinutes: 35),
    ServiceArea(zip: '600028', locality: 'Raja Annamalai Puram', city: 'Chennai', etaMinutes: 30),
    ServiceArea(zip: '600040', locality: 'Anna Nagar', city: 'Chennai', etaMinutes: 40),
    ServiceArea(zip: '641001', locality: 'Coimbatore Town', city: 'Coimbatore', etaMinutes: 45),
    ServiceArea(zip: '641037', locality: 'Saravanampatti', city: 'Coimbatore', etaMinutes: 40),
  ];

  static ServiceArea? findByZip(String zip) {
    try {
      return serviceableZips.firstWhere((e) => e.zip == zip.trim());
    } catch (_) {
      return null;
    }
  }

  static const List<ProductCategory> categories = [
    ProductCategory(id: 'fruits_veg', name: 'Fruits & Vegetables', icon: Icons.eco, color: Color(0xFF4CAF50)),
    ProductCategory(id: 'dairy_eggs', name: 'Dairy, Eggs & Bread', icon: Icons.egg, color: Color(0xFFFFC107)),
    ProductCategory(id: 'rice_dal', name: 'Rice, Atta & Dal', icon: Icons.rice_bowl, color: Color(0xFFFF9800)),
    ProductCategory(id: 'oil_ghee', name: 'Edible Oil & Ghee', icon: Icons.opacity, color: Color(0xFFFFB300)),
    ProductCategory(id: 'masala', name: 'Masalas & Dry Fruits', icon: Icons.spa, color: Color(0xFFE64A19)),
    ProductCategory(id: 'snacks', name: 'Chips & Namkeens', icon: Icons.fastfood, color: Color(0xFFF4511E)),
    ProductCategory(id: 'drinks', name: 'Drinks & Juices', icon: Icons.local_drink, color: Color(0xFF00ACC1)),
    ProductCategory(id: 'bakery', name: 'Bakery & Biscuits', icon: Icons.bakery_dining, color: Color(0xFF8D6E63)),
    ProductCategory(id: 'household', name: 'Cleaning Essentials', icon: Icons.cleaning_services, color: Color(0xFF5C6BC0)),
    ProductCategory(id: 'personal_care', name: 'Personal Care', icon: Icons.spa_outlined, color: Color(0xFFEC407A)),
  ];

  static final List<Product> products = [
    // Fruits & Vegetables
    Product(id: 'p1', categoryId: 'fruits_veg', name: 'Nendran Banana', unit: '1 kg', price: 55, mrp: 65, icon: Icons.food_bank, color: const Color(0xFFFDD835), rating: 4.4),
    Product(id: 'p2', categoryId: 'fruits_veg', name: 'Fresh Tomato', unit: '1 kg', price: 32, mrp: 40, icon: Icons.circle, color: const Color(0xFFE53935), rating: 4.1),
    Product(id: 'p3', categoryId: 'fruits_veg', name: 'Country Onion', unit: '1 kg', price: 38, icon: Icons.circle, color: const Color(0xFF8E24AA), rating: 4.3),
    Product(id: 'p4', categoryId: 'fruits_veg', name: 'Coimbatore Carrot', unit: '500 g', price: 24, mrp: 30, icon: Icons.grass, color: const Color(0xFFFB8C00), rating: 4.0),
    Product(id: 'p5', categoryId: 'fruits_veg', name: 'Alphonso Mango', unit: '1 kg', price: 180, mrp: 220, icon: Icons.food_bank, color: const Color(0xFFFBC02D), rating: 4.6),
    Product(id: 'p6', categoryId: 'fruits_veg', name: 'Coconut', unit: '1 pc', price: 28, icon: Icons.circle, color: const Color(0xFF6D4C41), rating: 4.2),

    // Dairy, Eggs & Bread
    Product(id: 'p7', categoryId: 'dairy_eggs', name: 'Aavin Toned Milk', unit: '500 ml', price: 25, icon: Icons.local_drink, color: const Color(0xFF64B5F6), rating: 4.5),
    Product(id: 'p8', categoryId: 'dairy_eggs', name: 'Country Eggs', unit: '6 pcs', price: 54, mrp: 60, icon: Icons.egg, color: const Color(0xFFFFCA28), rating: 4.3),
    Product(id: 'p9', categoryId: 'dairy_eggs', name: 'Milk Bread', unit: '400 g', price: 42, icon: Icons.bakery_dining, color: const Color(0xFFD7CCC8), rating: 4.0),
    Product(id: 'p10', categoryId: 'dairy_eggs', name: 'Curd Cup', unit: '400 g', price: 35, icon: Icons.icecream, color: const Color(0xFFECEFF1), rating: 4.4),

    // Rice, Atta & Dal
    Product(id: 'p11', categoryId: 'rice_dal', name: 'Ponni Boiled Rice', unit: '5 kg', price: 320, mrp: 360, icon: Icons.rice_bowl, color: const Color(0xFFFFF176), rating: 4.5),
    Product(id: 'p12', categoryId: 'rice_dal', name: 'Toor Dal', unit: '1 kg', price: 165, mrp: 180, icon: Icons.grain, color: const Color(0xFFFFB74D), rating: 4.2),
    Product(id: 'p13', categoryId: 'rice_dal', name: 'Wheat Atta', unit: '5 kg', price: 245, icon: Icons.grain, color: const Color(0xFFD7A86E), rating: 4.3),
    Product(id: 'p14', categoryId: 'rice_dal', name: 'Idli Rice', unit: '5 kg', price: 290, icon: Icons.rice_bowl, color: const Color(0xFFFFF8E1), rating: 4.4),

    // Edible Oil & Ghee
    Product(id: 'p15', categoryId: 'oil_ghee', name: 'Sunflower Oil', unit: '1 L', price: 145, mrp: 165, icon: Icons.opacity, color: const Color(0xFFFFD54F), rating: 4.1),
    Product(id: 'p16', categoryId: 'oil_ghee', name: 'Pure Cow Ghee', unit: '500 ml', price: 320, mrp: 350, icon: Icons.opacity, color: const Color(0xFFFFB300), rating: 4.6),
    Product(id: 'p17', categoryId: 'oil_ghee', name: 'Gingelly Oil', unit: '1 L', price: 210, icon: Icons.opacity, color: const Color(0xFF8D6E63), rating: 4.3),

    // Masalas & Dry Fruits
    Product(id: 'p18', categoryId: 'masala', name: 'Sambar Powder', unit: '200 g', price: 65, icon: Icons.spa, color: const Color(0xFFD84315), rating: 4.4),
    Product(id: 'p19', categoryId: 'masala', name: 'Turmeric Powder', unit: '100 g', price: 32, icon: Icons.spa, color: const Color(0xFFFFC107), rating: 4.2),
    Product(id: 'p20', categoryId: 'masala', name: 'Cashew Nuts', unit: '250 g', price: 210, mrp: 240, icon: Icons.eco, color: const Color(0xFFD7CCC8), rating: 4.5),

    // Chips & Namkeens
    Product(id: 'p21', categoryId: 'snacks', name: 'Banana Chips', unit: '200 g', price: 60, icon: Icons.fastfood, color: const Color(0xFFFDD835), rating: 4.3),
    Product(id: 'p22', categoryId: 'snacks', name: 'Mixture', unit: '200 g', price: 55, mrp: 65, icon: Icons.fastfood, color: const Color(0xFFFF8A65), rating: 4.4),
    Product(id: 'p23', categoryId: 'snacks', name: 'Murukku', unit: '250 g', price: 70, icon: Icons.fastfood, color: const Color(0xFFBCAAA4), rating: 4.5),

    // Drinks & Juices
    Product(id: 'p24', categoryId: 'drinks', name: 'Tender Coconut Water', unit: '200 ml', price: 40, icon: Icons.local_drink, color: const Color(0xFF80DEEA), rating: 4.2),
    Product(id: 'p25', categoryId: 'drinks', name: 'Mango Juice', unit: '1 L', price: 95, mrp: 110, icon: Icons.local_drink, color: const Color(0xFFFFB300), rating: 4.1),

    // Bakery & Biscuits
    Product(id: 'p26', categoryId: 'bakery', name: 'Marie Gold Biscuit', unit: '250 g', price: 30, icon: Icons.cookie, color: const Color(0xFFFFE082), rating: 4.3),
    Product(id: 'p27', categoryId: 'bakery', name: 'Rusk Toast', unit: '300 g', price: 48, icon: Icons.bakery_dining, color: const Color(0xFFD7CCC8), rating: 4.0),

    // Household
    Product(id: 'p28', categoryId: 'household', name: 'Dishwash Liquid', unit: '500 ml', price: 85, mrp: 95, icon: Icons.cleaning_services, color: const Color(0xFF4FC3F7), rating: 4.2),
    Product(id: 'p29', categoryId: 'household', name: 'Detergent Powder', unit: '1 kg', price: 110, icon: Icons.local_laundry_service, color: const Color(0xFF7986CB), rating: 4.3),
    Product(id: 'p30', categoryId: 'household', name: 'Floor Cleaner', unit: '1 L', price: 99, mrp: 120, icon: Icons.cleaning_services, color: const Color(0xFF64B5F6), rating: 4.1),

    // Personal Care
    Product(id: 'p31', categoryId: 'personal_care', name: 'Herbal Soap', unit: '4 x 100 g', price: 88, mrp: 100, icon: Icons.spa_outlined, color: const Color(0xFF81C784), rating: 4.4),
    Product(id: 'p32', categoryId: 'personal_care', name: 'Toothpaste', unit: '200 g', price: 95, icon: Icons.spa_outlined, color: const Color(0xFF4DD0E1), rating: 4.5),
    Product(id: 'p33', categoryId: 'personal_care', name: 'Shampoo', unit: '340 ml', price: 175, mrp: 199, icon: Icons.spa_outlined, color: const Color(0xFFBA68C8), rating: 4.2),
  ];

  static List<Product> byCategory(String categoryId) =>
      products.where((p) => p.categoryId == categoryId).toList();

  static List<Product> get dealsOfTheDay =>
      products.where((p) => p.discountPercent != null && p.discountPercent! >= 10).toList();

  static List<Product> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return [];
    return products.where((p) => p.name.toLowerCase().contains(q)).toList();
  }
}
