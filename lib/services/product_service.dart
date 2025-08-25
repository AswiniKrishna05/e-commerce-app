import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';
import '../utils/sample_data.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Local storage for favorites (in-memory for now)
  static Map<String, List<String>> _localFavorites = {};

  // Get all products - Always use local data
  Stream<List<ProductModel>> getProducts() {
    print('ProductService: Loading local sample products');
    final products = SampleData.getProductModels();
    print('ProductService: Loaded ${products.length} local products');
    return Stream.value(products);
  }

  // Get product by ID - Always use local data
  Future<ProductModel?> getProductById(String productId) async {
    print('ProductService: Getting product by ID: $productId');
    final localProducts = SampleData.getProductModels();
    try {
      final product = localProducts.firstWhere((product) => product.id == productId);
      print('ProductService: Found product: ${product.name}');
      return product;
    } catch (e) {
      print('ProductService: Product not found: $productId');
      return null;
    }
  }

  // Get products by category - Always use local data
  Stream<List<ProductModel>> getProductsByCategory(String category) {
    print('ProductService: Getting products by category: $category');
    final localProducts = SampleData.getProductModels();
    final filteredProducts = localProducts.where((product) => product.category == category).toList();
    print('ProductService: Found ${filteredProducts.length} products in category: $category');
    return Stream.value(filteredProducts);
  }

  // Toggle favorite for a product - Use local storage
  Future<void> toggleFavorite(String userId, String productId) async {
    print('ProductService: Toggling favorite for user: $userId, product: $productId');
    
    if (!_localFavorites.containsKey(userId)) {
      _localFavorites[userId] = [];
    }
    
    final userFavorites = _localFavorites[userId]!;
    
    if (userFavorites.contains(productId)) {
      userFavorites.remove(productId);
      print('ProductService: Removed from favorites: $productId');
    } else {
      userFavorites.add(productId);
      print('ProductService: Added to favorites: $productId');
    }
  }

  // Get user favorites - Use local storage
  Stream<List<String>> getUserFavorites(String userId) {
    print('ProductService: Getting favorites for user: $userId');
    final favorites = _localFavorites[userId] ?? [];
    print('ProductService: Found ${favorites.length} favorites');
    return Stream.value(favorites);
  }

  // Check if product is favorite - Use local storage
  Stream<bool> isProductFavorite(String userId, String productId) {
    final favorites = _localFavorites[userId] ?? [];
    final isFavorite = favorites.contains(productId);
    print('ProductService: Product $productId is favorite: $isFavorite');
    return Stream.value(isFavorite);
  }

  // Search products - Always use local data
  Stream<List<ProductModel>> searchProducts(String query) {
    print('ProductService: Searching products with query: $query');
    final localProducts = SampleData.getProductModels();
    final searchResults = localProducts.where((product) =>
      product.name.toLowerCase().contains(query.toLowerCase()) ||
      product.description.toLowerCase().contains(query.toLowerCase())
    ).toList();
    print('ProductService: Found ${searchResults.length} search results');
    return Stream.value(searchResults);
  }

  // Populate sample products - Not needed for local data, but kept for compatibility
  Future<void> populateSampleProducts() async {
    print('ProductService: Sample products are already available locally');
    // No action needed since we always use local data
  }

  // Clear all products - Not applicable for local data
  Future<void> clearAllProducts() async {
    print('ProductService: Cannot clear local sample products');
    // No action needed since we always use local data
  }
}
