import 'package:flutter/material.dart';

import '../models/product.dart';

const List<Product> localProducts = [
  Product(
    id: 'p1',
    name: 'Wireless Headphones',
    price: 1000,
    icon: Icons.headphones,
    color: Colors.indigo,
    category: 'Electronics',
  ),
  Product(
    id: 'p2',
    name: 'Smart Watch',
    price: 800,
    icon: Icons.watch,
    color: Colors.teal,
    category: 'Electronics',
  ),
  Product(
    id: 'p3',
    name: 'Running Sneakers',
    price: 2000,
    icon: Icons.directions_run,
    color: Colors.deepOrange,
    category: 'Fashion',
  ),
  Product(
    id: 'p4',
    name: 'Cotton T-Shirt',
    price: 650,
    icon: Icons.checkroom,
    color: Colors.blue,
    category: 'Fashion',
  ),
  Product(
    id: 'p5',
    name: 'Travel Backpack',
    price: 1200,
    icon: Icons.backpack,
    color: Colors.brown,
    category: 'Accessories',
  ),
  Product(
    id: 'p6',
    name: 'Classic Sunglasses',
    price: 400,
    icon: Icons.wb_sunny,
    color: Colors.amber,
    category: 'Accessories',
  ),
  Product(
    id: 'p7',
    name: 'LED Desk Lamp',
    price: 500,
    icon: Icons.lightbulb,
    color: Colors.purple,
    category: 'Home',
  ),
  Product(
    id: 'p8',
    name: 'Ceramic Coffee Mug',
    price: 250,
    icon: Icons.coffee,
    color: Colors.redAccent,
    category: 'Home',
  ),
];
