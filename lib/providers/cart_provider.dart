import 'package:flutter/material.dart';
import 'package:kenz_cake/models/cart_item.dart';
import 'package:kenz_cake/data/items.dart';
import 'package:kenz_cake/core/firebase_service.dart';
import 'package:kenz_cake/providers/auth_provider.dart';

class CartProvider with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  final AuthProvider _authProvider;
  final Map<String, CartItem> _items = {};
  bool _isLoading = false;

  CartProvider(this._authProvider) {
    _authProvider.addListener(_onUserChanged);
  }

  void _onUserChanged() {
    if (_authProvider.isAuthenticated && _authProvider.user != null) {
      loadCart(_authProvider.user!.uid);
    } else {
      _items.clear();
      notifyListeners();
    }
  }

  Map<String, CartItem> get items => _items;
  bool get isLoading => _isLoading;

  int get itemCount => _items.length;

  double get totalAmount {
    return _items.values.fold(0.0, (sum, item) => sum + item.total);
  }

  void loadCart(String userId) {
    _isLoading = true;
    notifyListeners();

    _firebaseService.getCartStream(userId).listen((snapshot) {
      if (snapshot.exists) {
        final data = snapshot.data() as Map<String, dynamic>;
        final itemsData = List<Map<String, dynamic>>.from(data['items'] ?? []);

        _items.clear();
        for (final itemData in itemsData) {
          final item = CartItem(
            id: itemData['id'],
            name: itemData['name'],
            image: itemData['image'],
            price: itemData['price'],
            quantity: itemData['quantity'],
          );
          _items[item.name] = item;
        }
      } else {
        _items.clear();
      }
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> updateQuantity(String name, int quantity, String userId) async {
    if (_items.containsKey(name)) {
      if (quantity > 0) {
        final existingItem = _items[name]!;
        final updatedItem = CartItem(
          id: existingItem.id,
          name: existingItem.name,
          image: existingItem.image,
          price: existingItem.price,
          quantity: quantity,
        );
        _items[name] = updatedItem;
        await _firebaseService.updateCartItemQuantity(userId, name, quantity);
      } else {
        await removeItem(name, userId);
      }
      notifyListeners();
    }
  }

  Future<void> addItem(Cakes cake, String userId, {int quantity = 1}) async {
    try {
      if (_items.containsKey(cake.name)) {
        final existingItem = _items[cake.name]!;
        final newQuantity = existingItem.quantity + quantity;
        await updateQuantity(cake.name, newQuantity, userId);
      } else {
        final newItem = CartItem(
          id: DateTime.now().toString(),
          name: cake.name,
          image: cake.image,
          price: cake.price,
          quantity: quantity,
        );
        _items[cake.name] = newItem;
        await _firebaseService.addToCart(userId, newItem);
        notifyListeners();
      }
    } catch (e) {
      // Log error for debugging (consider using a proper logging solution)
      rethrow;
    }
  }

  Future<void> removeItem(String name, String userId) async {
    _items.remove(name);
    await _firebaseService.removeFromCart(userId, name);
    notifyListeners();
  }

  Future<void> clear(String userId) async {
    _items.clear();
    await _firebaseService.clearCart(userId);
    notifyListeners();
  }
}
