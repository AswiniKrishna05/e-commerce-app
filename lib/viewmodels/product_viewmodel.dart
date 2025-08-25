import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';
import '../services/auth_service.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductService _productService = ProductService();
  final AuthService _authService = AuthService();
  
  List<ProductModel> _products = [];
  List<String> _favorites = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<ProductModel> get products => _products;
  List<String> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Load products
  void loadProducts() {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    _productService.getProducts().listen(
      (products) {
        _products = products;
        _isLoading = false;
        notifyListeners();
        print('Loaded ${products.length} products');
      },
      onError: (error) {
        _errorMessage = "Failed to load products: $error";
        _isLoading = false;
        notifyListeners();
        print('Error loading products: $error');
      },
    );
  }

  // Load user favorites
  void loadFavorites() {
    final user = _authService.currentUser;
    if (user != null) {
      _productService.getUserFavorites(user.uid).listen(
        (favorites) {
          _favorites = favorites;
          notifyListeners();
          print('Loaded ${favorites.length} favorites');
        },
        onError: (error) {
          print("Error loading favorites: $error");
        },
      );
    }
  }

  // Toggle favorite
  Future<void> toggleFavorite(String productId) async {
    final user = _authService.currentUser;
    if (user != null) {
      try {
        await _productService.toggleFavorite(user.uid, productId);
      } catch (e) {
        print('Error toggling favorite: $e');
        _errorMessage = "Failed to update favorite";
        notifyListeners();
      }
    }
  }

  // Check if product is favorite
  bool isFavorite(String productId) {
    return _favorites.contains(productId);
  }

  // Search products
  void searchProducts(String query) {
    if (query.isEmpty) {
      loadProducts();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    _productService.searchProducts(query).listen(
      (products) {
        _products = products;
        _isLoading = false;
        notifyListeners();
        print('Search results: ${products.length} products');
      },
      onError: (error) {
        _errorMessage = "Failed to search products: $error";
        _isLoading = false;
        notifyListeners();
        print('Error searching products: $error');
      },
    );
  }

  // Get products by category
  void getProductsByCategory(String category) {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    _productService.getProductsByCategory(category).listen(
      (products) {
        _products = products;
        _isLoading = false;
        notifyListeners();
        print('Category results: ${products.length} products in $category');
      },
      onError: (error) {
        _errorMessage = "Failed to load products: $error";
        _isLoading = false;
        notifyListeners();
        print('Error loading category products: $error');
      },
    );
  }

  // Populate sample products
  Future<void> populateSampleProducts() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      await _productService.populateSampleProducts();
      
      _isLoading = false;
      notifyListeners();
      
      // Reload products after populating
      loadProducts();
    } catch (e) {
      _errorMessage = "Failed to populate sample products: $e";
      _isLoading = false;
      notifyListeners();
      print('Error populating sample products: $e');
    }
  }

  // Clear all products (for testing)
  Future<void> clearAllProducts() async {
    try {
      await _productService.clearAllProducts();
      _products = [];
      notifyListeners();
    } catch (e) {
      _errorMessage = "Failed to clear products: $e";
      notifyListeners();
      print('Error clearing products: $e');
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
