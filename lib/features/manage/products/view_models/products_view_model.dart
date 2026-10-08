import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductsViewModel extends ChangeNotifier {
  final List<ProductModel> _products = [];
  String _selectedStockFilter = 'All Items';
  String _selectedCategory = 'All Categories';
  String _selectedSort = 'Newest Added';
  String _searchQuery = '';
  bool _isGridView = false; // Mobile-friendly list/card view by default, toggleable to grid

  List<ProductModel> get allProducts => List.unmodifiable(_products);
  String get selectedStockFilter => _selectedStockFilter;
  String get selectedCategory => _selectedCategory;
  String get selectedSort => _selectedSort;
  String get searchQuery => _searchQuery;
  bool get isGridView => _isGridView;

  final List<String> stockFilterTabs = const [
    'All Items',
    'In Stock',
    'Low Stock (≤5)',
    'Out of Stock',
  ];

  final List<String> categoryOptions = const [
    'All Categories',
    'Consulting & Advisory',
    'Digital Services',
    'Physical Goods',
  ];

  final List<String> sortOptions = const [
    'Newest Added',
    'Price: Low to High',
    'Price: High to Low',
    'Name: A-Z',
  ];

  ProductsViewModel() {
    _initDemoProducts();
  }

  void _initDemoProducts() {
    _products.addAll([
      ProductModel(
        id: 'prod-101',
        title: 'Agri Research paper',
        sku: 'Re-CAT1',
        category: 'Consulting & Advisory',
        duration: '60 mins',
        price: 8000.0,
        stockCount: 0,
        stockStatus: ProductStockStatus.outOfStock,
        publishStatus: ProductPublishStatus.paused,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ]);
  }

  // Filtered & Sorted products list
  List<ProductModel> get filteredProducts {
    final list = _products.where((product) {
      // 1. Stock Status Filter
      if (_selectedStockFilter != 'All Items') {
        if (_selectedStockFilter == 'In Stock' &&
            product.stockStatus != ProductStockStatus.inStock) {
          return false;
        }
        if (_selectedStockFilter == 'Low Stock (≤5)' &&
            product.stockStatus != ProductStockStatus.lowStock) {
          return false;
        }
        if (_selectedStockFilter == 'Out of Stock' &&
            product.stockStatus != ProductStockStatus.outOfStock) {
          return false;
        }
      }

      // 2. Category Filter
      if (_selectedCategory != 'All Categories') {
        if (product.category.toLowerCase() != _selectedCategory.toLowerCase()) {
          return false;
        }
      }

      // 3. Search query filter (title, SKU, category)
      if (_searchQuery.trim().isNotEmpty) {
        final query = _searchQuery.toLowerCase().trim();
        final matchesTitle = product.title.toLowerCase().contains(query);
        final matchesSku = product.sku.toLowerCase().contains(query);
        final matchesCategory = product.category.toLowerCase().contains(query);

        if (!matchesTitle && !matchesSku && !matchesCategory) {
          return false;
        }
      }

      return true;
    }).toList();

    // Sorting
    switch (_selectedSort) {
      case 'Price: Low to High':
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price: High to Low':
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Name: A-Z':
        list.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 'Newest Added':
      default:
        list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }

    return list;
  }

  // Metrics
  int get totalProductsCount => _products.length;
  int get inStockCount =>
      _products.where((p) => p.stockStatus == ProductStockStatus.inStock).length;
  int get lowStockCount =>
      _products.where((p) => p.stockStatus == ProductStockStatus.lowStock).length;
  int get outOfStockCount => _products
      .where((p) => p.stockStatus == ProductStockStatus.outOfStock)
      .length;

  double get catalogValue => _products.fold<double>(
        0.0,
        (sum, p) => sum + p.price,
      );

  // Setters & Mutations
  void setStockFilter(String filter) {
    _selectedStockFilter = filter;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSort(String sort) {
    _selectedSort = sort;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleViewMode() {
    _isGridView = !_isGridView;
    notifyListeners();
  }

  void addProduct(ProductModel product) {
    _products.insert(0, product);
    notifyListeners();
  }

  void deleteProduct(String productId) {
    _products.removeWhere((p) => p.id == productId);
    notifyListeners();
  }

  void togglePublishStatus(String productId) {
    final index = _products.indexWhere((p) => p.id == productId);
    if (index != -1) {
      final current = _products[index].publishStatus;
      final updated = current == ProductPublishStatus.active
          ? ProductPublishStatus.paused
          : ProductPublishStatus.active;
      _products[index] = _products[index].copyWith(publishStatus: updated);
      notifyListeners();
    }
  }
}
