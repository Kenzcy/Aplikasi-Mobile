import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import 'package:kenz_cake/models/order.dart';
import 'package:kenz_cake/models/cart_item.dart';
import 'package:kenz_cake/models/delivery_address.dart';
import 'package:kenz_cake/providers/auth_provider.dart';

class OrderProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final AuthProvider _authProvider;
  List<Order> _orders = [];
  bool isLoading = false;

  OrderProvider(this._authProvider) {
    _authProvider.addListener(_onUserChanged);
  }

  void _onUserChanged() {
    if (_authProvider.isAuthenticated && _authProvider.user != null) {
      loadOrders(_authProvider.user!.uid);
    } else {
      _orders.clear();
      notifyListeners();
    }
  }

  List<Order> get orders => _orders;

  Future<void> loadOrders(String userId) async {
    isLoading = true;
    notifyListeners();
    try {
      final querySnapshot = await _firestore
          .collection('orders')
          .where('userId', isEqualTo: userId)
          .orderBy('orderDate', descending: true)
          .get();

      _orders = querySnapshot.docs
          .map((doc) => Order.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      debugPrint('Error loading orders: $e');
    }
    isLoading = false;
    notifyListeners();
  }

  Future<bool> addOrder({
    required String userId,
    required List<CartItem> items,
    required double totalAmount,
    required DeliveryAddress deliveryAddress,
    required String paymentMethod,
  }) async {
    isLoading = true;
    notifyListeners();
    try {
      final orderDate = DateTime.now();
      final newOrderRef = await _firestore.collection('orders').add({
        'userId': userId,
        'items': items.map((item) => item.toMap()).toList(),
        'totalAmount': totalAmount,
        'deliveryAddress': deliveryAddress.toMap(),
        'paymentMethod': paymentMethod,
        'orderDate': Timestamp.fromDate(orderDate),
      });

      // Optimistic update
      final newOrder = Order(
        id: newOrderRef.id,
        userId: userId,
        items: items,
        totalAmount: totalAmount,
        deliveryAddress: deliveryAddress,
        paymentMethod: paymentMethod,
        orderDate: orderDate,
      );
      _orders.insert(0, newOrder);
      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error adding order: $e');
      isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
