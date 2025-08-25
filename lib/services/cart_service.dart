import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';
import '../utils/sample_data.dart';

class CartService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Local storage for cart items (in-memory for now)
  static Map<String, List<CartItemModel>> _localCart = {};

  // Get user cart - Use local storage
  Stream<List<CartItemModel>> getUserCart(String userId) {
    print('CartService: Getting cart for user: $userId');
    final cartItems = _localCart[userId] ?? [];
    print('CartService: Found ${cartItems.length} cart items');
    return Stream.value(cartItems);
  }

  // Add item to cart - Use local storage
  Future<void> addToCart(String userId, String productId, int quantity) async {
    print('CartService: Adding to cart - user: $userId, product: $productId, quantity: $quantity');
    
    if (!_localCart.containsKey(userId)) {
      _localCart[userId] = [];
    }
    
    final cartItems = _localCart[userId]!;
    
    // Check if item already exists in cart
    final existingIndex = cartItems.indexWhere((item) => item.product.id == productId);
    
    if (existingIndex != -1) {
      // Update quantity
      cartItems[existingIndex] = cartItems[existingIndex].copyWith(
        quantity: cartItems[existingIndex].quantity + quantity,
      );
      print('CartService: Updated quantity for existing item');
    } else {
      // Add new item
      final product = await getProductById(productId);
      if (product != null) {
        final cartItem = CartItemModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          product: product,
          quantity: quantity,
          addedAt: DateTime.now(),
        );
        cartItems.add(cartItem);
        print('CartService: Added new item to cart');
      }
    }
  }

  // Update cart item quantity - Use local storage
  Future<void> updateCartItemQuantity(String userId, String productId, int quantity) async {
    print('CartService: Updating quantity - user: $userId, product: $productId, quantity: $quantity');
    
    final cartItems = _localCart[userId] ?? [];
    final itemIndex = cartItems.indexWhere((item) => item.product.id == productId);
    
    if (itemIndex != -1) {
      if (quantity <= 0) {
        cartItems.removeAt(itemIndex);
        print('CartService: Removed item from cart');
      } else {
        cartItems[itemIndex] = cartItems[itemIndex].copyWith(quantity: quantity);
        print('CartService: Updated item quantity');
      }
    }
  }

  // Remove item from cart - Use local storage
  Future<void> removeFromCart(String userId, String productId) async {
    print('CartService: Removing from cart - user: $userId, product: $productId');
    
    final cartItems = _localCart[userId] ?? [];
    cartItems.removeWhere((item) => item.product.id == productId);
    print('CartService: Item removed from cart');
  }

  // Clear cart - Use local storage
  Future<void> clearCart(String userId) async {
    print('CartService: Clearing cart for user: $userId');
    _localCart[userId] = [];
    print('CartService: Cart cleared');
  }

  // Get product by ID - Use local data
  Future<ProductModel?> getProductById(String productId) async {
    print('CartService: Getting product by ID: $productId');
    final localProducts = SampleData.getProductModels();
    try {
      final product = localProducts.firstWhere((product) => product.id == productId);
      print('CartService: Found product: ${product.name}');
      return product;
    } catch (e) {
      print('CartService: Product not found: $productId');
      return null;
    }
  }
}
