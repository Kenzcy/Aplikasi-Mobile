import 'package:flutter/material.dart';
import 'package:kenz_cake/models/delivery_address.dart';
import 'package:kenz_cake/core/firebase_service.dart';

class DeliveryProvider with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  List<DeliveryAddress> _deliveryAddresses = [];
  bool _isLoading = false;

  List<DeliveryAddress> get deliveryAddresses => _deliveryAddresses;
  bool get isLoading => _isLoading;

  void loadDeliveryAddresses(String userId) {
    _isLoading = true;
    notifyListeners();

    _firebaseService.getDeliveryAddressesStream(userId).listen((snapshot) {
      if (snapshot.exists) {
        final data = snapshot.data() as Map<String, dynamic>;
        final addressesData =
            List<Map<String, dynamic>>.from(data['addresses'] ?? []);

        _deliveryAddresses = addressesData.map((addressData) {
          return DeliveryAddress.fromMap(addressData);
        }).toList();
      } else {
        _deliveryAddresses = [];
      }
      _isLoading = false;
      notifyListeners();
    }, onError: (error) {
      // ignore: avoid_print
      print("Error loading delivery addresses: $error");
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> addDeliveryAddress(
      DeliveryAddress address, String userId) async {
    try {
      await _firebaseService.addDeliveryAddress(userId, address);

      // Create a new list for immutability
      List<DeliveryAddress> updatedAddresses = List.from(_deliveryAddresses);

      // If the new address is default, make sure no other address is.
      if (address.isDefault) {
        updatedAddresses = updatedAddresses
            .map((addr) => addr.copyWith(isDefault: false))
            .toList();
      }

      updatedAddresses.add(address);
      _deliveryAddresses = updatedAddresses;
      notifyListeners();
    } catch (e) {
      // ignore: avoid_print
      print('Failed to add delivery address: $e');
      // Re-throw the exception to be caught in the UI layer if needed
      rethrow;
    }
  }

  Future<void> removeDeliveryAddress(String addressId, String userId) async {
    try {
      await _firebaseService.removeDeliveryAddress(userId, addressId);

      _deliveryAddresses.removeWhere((address) => address.id == addressId);

      // If the removed address was default and there are other addresses,
      // make the first remaining address the new default.
      final wasDefault =
          !_deliveryAddresses.any((address) => address.isDefault);
      if (wasDefault && _deliveryAddresses.isNotEmpty) {
        final newDefaultId = _deliveryAddresses.first.id;
        await setDefaultAddress(newDefaultId, userId); // This will handle the update
      } else {
        notifyListeners();
      }
    } catch (e) {
      // ignore: avoid_print
      print('Failed to remove delivery address: $e');
      rethrow;
    }
  }

  Future<void> setDefaultAddress(String addressId, String userId) async {
    try {
      await _firebaseService.setDefaultDeliveryAddress(userId, addressId);

      _deliveryAddresses = _deliveryAddresses.map((address) {
        return address.copyWith(isDefault: address.id == addressId);
      }).toList();

      notifyListeners();
    } catch (e) {
      // ignore: avoid_print
      print('Failed to set default address: $e');
      rethrow;
    }
  }

  DeliveryAddress? getDefaultAddress() {
    try {
      return _deliveryAddresses.firstWhere((address) => address.isDefault);
    } catch (e) {
      return _deliveryAddresses.isNotEmpty ? _deliveryAddresses.first : null;
    }
  }

  bool hasAddresses() {
    return _deliveryAddresses.isNotEmpty;
  }
}
