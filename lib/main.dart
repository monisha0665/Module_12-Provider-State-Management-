import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/filter_provider.dart';
import 'screens/product_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => FilterProvider()),
      ],
      child: MaterialApp(
        title: 'Product Cart App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6C63FF),
            secondary: const Color(0xFFFF6584),
          ),
          scaffoldBackgroundColor: const Color(0xFFF5F6FF),
          appBarTheme: const AppBarTheme(
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: false,
          ),
          useMaterial3: true,
        ),
        home: const ProductListScreen(),
      ),
    );
  }
}
