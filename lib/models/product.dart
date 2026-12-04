import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final double price;
  final IconData icon;
  final Color color;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.icon,
    required this.color,
    required this.category,
  });
}
