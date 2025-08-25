import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';
import '../services/order_service.dart';
import '../services/auth_service.dart';

class OrderViewModel extends ChangeNotifier {
  final OrderService _orderService = OrderService();
  final AuthService _authService = AuthService();
  
  List<OrderModel> _orders = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<OrderModel> get orders => _orders;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Load user orders
  void loadOrders() {
    final user = _authService.currentUser;
    if (user != null) {
      print('OrderViewModel: Loading orders for user: ${user.uid}');
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      _orderService.getUserOrders(user.uid).listen(
        (orders) {
          print('OrderViewModel: Loaded ${orders.length} orders');
          _orders = orders;
          _isLoading = false;
          notifyListeners();
        },
        onError: (error) {
          print('OrderViewModel: Error loading orders: $error');
          _errorMessage = "Failed to load orders";
          _isLoading = false;
          notifyListeners();
        },
      );
    } else {
      print('OrderViewModel: No user found, cannot load orders');
    }
  }

  // Place order
  Future<String?> placeOrder(List<CartItemModel> items, double totalAmount, String? shippingAddress) async {
    final user = _authService.currentUser;
    if (user != null) {
      print('OrderViewModel: Placing order for user: ${user.uid}');
      print('OrderViewModel: Items count: ${items.length}, Total: $totalAmount');
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      try {
        final orderId = await _orderService.placeOrder(user.uid, items, totalAmount, shippingAddress);
        print('OrderViewModel: Order placed with ID: $orderId');
        _isLoading = false;
        notifyListeners();
        
        // Reload orders to show the new order
        if (orderId != null) {
          print('OrderViewModel: Reloading orders after successful placement');
          loadOrders();
        }
        
        return orderId;
      } catch (e) {
        print('OrderViewModel: Error placing order: $e');
        _errorMessage = "Failed to place order";
        _isLoading = false;
        notifyListeners();
        return null;
      }
    } else {
      print('OrderViewModel: No user found, cannot place order');
    }
    return null;
  }

  // Cancel order
  Future<void> cancelOrder(String orderId) async {
    try {
      print('OrderViewModel: Cancelling order: $orderId');
      await _orderService.cancelOrder(orderId);
      print('OrderViewModel: Order cancelled, reloading orders');
      // Reload orders to reflect changes
      loadOrders();
    } catch (e) {
      print('OrderViewModel: Error cancelling order: $e');
      _errorMessage = "Failed to cancel order";
      notifyListeners();
    }
  }

  // Get order by ID
  Future<OrderModel?> getOrderById(String orderId) async {
    try {
      return await _orderService.getOrderById(orderId);
    } catch (e) {
      _errorMessage = "Failed to load order details";
      notifyListeners();
      return null;
    }
  }

  // Get orders by status
  List<OrderModel> getOrdersByStatus(String status) {
    return _orders.where((order) => order.status == status).toList();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
