import 'package:flutter/material.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';
import '../services/cart_service.dart';
import '../services/auth_service.dart';

class CartViewModel extends ChangeNotifier {
  final CartService _cartService = CartService();
  final AuthService _authService = AuthService();
  
  List<CartItemModel> _cartItems = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<CartItemModel> get cartItems => _cartItems;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  double get totalAmount {
    return _cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  }

  int get itemCount {
    return _cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  // Load user cart
  void loadCart() {
    final user = _authService.currentUser;
    if (user != null) {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      _cartService.getUserCart(user.uid).listen(
        (cartItems) {
          _cartItems = cartItems;
          _isLoading = false;
          notifyListeners();
        },
        onError: (error) {
          _errorMessage = "Failed to load cart";
          _isLoading = false;
          notifyListeners();
        },
      );
    }
  }

  // Add to cart
  Future<void> addToCart(String productId, int quantity) async {
    final user = _authService.currentUser;
    if (user != null) {
      try {
        await _cartService.addToCart(user.uid, productId, quantity);
        print('CartViewModel: Added to cart successfully');
        // Reload cart to update the UI
        loadCart();
      } catch (e) {
        print('CartViewModel: Error adding to cart: $e');
        _errorMessage = "Failed to add to cart";
        notifyListeners();
      }
    }
  }

  // Update cart item quantity
  Future<void> updateQuantity(String productId, int quantity) async {
    final user = _authService.currentUser;
    if (user != null) {
      try {
        await _cartService.updateCartItemQuantity(user.uid, productId, quantity);
        // Reload cart to update the UI
        loadCart();
      } catch (e) {
        _errorMessage = "Failed to update quantity";
        notifyListeners();
      }
    }
  }

  // Remove item from cart
  Future<void> removeFromCart(String productId) async {
    final user = _authService.currentUser;
    if (user != null) {
      try {
        await _cartService.removeFromCart(user.uid, productId);
        // Reload cart to update the UI
        loadCart();
      } catch (e) {
        _errorMessage = "Failed to remove item from cart";
        notifyListeners();
      }
    }
  }

  // Clear cart
  Future<void> clearCart() async {
    final user = _authService.currentUser;
    if (user != null) {
      try {
        await _cartService.clearCart(user.uid);
        // Reload cart to update the UI
        loadCart();
      } catch (e) {
        _errorMessage = "Failed to clear cart";
        notifyListeners();
      }
    }
  }

  // Get cart item by product ID
  CartItemModel? getCartItem(String productId) {
    try {
      return _cartItems.firstWhere((item) => item.product.id == productId);
    } catch (e) {
      return null;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
