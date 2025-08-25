import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';

class OrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Local storage for orders (in-memory for now)
  static Map<String, List<OrderModel>> _localOrders = {};

  // Place order - Use local storage
  Future<String?> placeOrder(String userId, List<CartItemModel> items, double totalAmount, String? shippingAddress) async {
    try {
      if (!_localOrders.containsKey(userId)) {
        _localOrders[userId] = [];
      }
      
      final orderId = DateTime.now().millisecondsSinceEpoch.toString();
      final order = OrderModel(
        id: orderId,
        userId: userId,
        items: items,
        totalAmount: totalAmount,
        status: 'pending',
        createdAt: DateTime.now(),
        shippingAddress: shippingAddress,
      );

      _localOrders[userId]!.add(order);
      print('OrderService: Order placed successfully with ID: $orderId');
      return orderId;
    } catch (e) {
      print('OrderService: Error placing order: $e');
      return null;
    }
  }

  // Get user orders - Use local storage
  Stream<List<OrderModel>> getUserOrders(String userId) {
    print('OrderService: Getting orders for user: $userId');
    final orders = _localOrders[userId] ?? [];
    // Sort by creation date (newest first)
    orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    print('OrderService: Found ${orders.length} orders');
    return Stream.value(orders);
  }

  // Get order by ID
  Future<OrderModel?> getOrderById(String orderId) async {
    try {
      final doc = await _firestore.collection('orders').doc(orderId).get();
      if (doc.exists) {
        final data = doc.data()!;
        data['id'] = doc.id;
        return OrderModel.fromMap(data);
      }
      return null;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  // Update order status
  Future<void> updateOrderStatus(String orderId, String status) async {
    try {
      await _firestore.collection('orders').doc(orderId).update({
        'status': status,
      });
    } catch (e) {
      print(e.toString());
    }
  }

  // Get all orders (for admin)
  Stream<List<OrderModel>> getAllOrders() {
    return _firestore
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return OrderModel.fromMap(data);
      }).toList();
    });
  }

  // Get orders by status
  Stream<List<OrderModel>> getOrdersByStatus(String status) {
    return _firestore
        .collection('orders')
        .where('status', isEqualTo: status)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return OrderModel.fromMap(data);
      }).toList();
    });
  }

  // Cancel order - Use local storage
  Future<void> cancelOrder(String orderId) async {
    try {
      print('OrderService: Cancelling order: $orderId');
      
      // Find the order in local storage
      for (final userOrders in _localOrders.values) {
        final orderIndex = userOrders.indexWhere((order) => order.id == orderId);
        if (orderIndex != -1) {
          // Update the order status to cancelled
          userOrders[orderIndex] = userOrders[orderIndex].copyWith(status: 'cancelled');
          print('OrderService: Order cancelled successfully');
          return;
        }
      }
      print('OrderService: Order not found: $orderId');
    } catch (e) {
      print('OrderService: Error cancelling order: $e');
    }
  }
}
