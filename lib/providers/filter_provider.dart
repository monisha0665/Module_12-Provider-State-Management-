import 'package:flutter/foundation.dart';
import '../data/local_products.dart';
import '../models/product.dart';

class FilterProvider extends ChangeNotifier {
  String _searchQuery = '';
  String _selectedCategory = 'All';

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  List<String> get categories {
    final categorySet = <String>{'All'};
    for (final product in localProducts) {
      categorySet.add(product.category);
    }
    return categorySet.toList();
  }

  List<Product> get filteredProducts {
    final query = _searchQuery.trim().toLowerCase();
    return localProducts.where((product) {
      final matchesCategory =
          _selectedCategory == 'All' || product.category == _selectedCategory;
      final matchesSearch =
          query.isEmpty || product.name.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void resetFilters() {
    _searchQuery = '';
    _selectedCategory = 'All';
    notifyListeners();
  }
}
