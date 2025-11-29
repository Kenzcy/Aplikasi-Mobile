import 'package:flutter/material.dart';
import 'package:kenz_cake/models/payment_account.dart';
import 'package:kenz_cake/core/firebase_service.dart';

class PaymentProvider with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  List<PaymentAccount> _paymentAccounts = [];
  bool _isLoading = false;

  List<PaymentAccount> get paymentAccounts => _paymentAccounts;
  bool get isLoading => _isLoading;

  void loadPaymentAccounts(String userId) {
    _isLoading = true;
    notifyListeners();

    _firebaseService.getPaymentAccountsStream(userId).listen((snapshot) {
      if (snapshot.exists) {
        final data = snapshot.data() as Map<String, dynamic>;
        final accountsData =
            List<Map<String, dynamic>>.from(data['accounts'] ?? []);

        _paymentAccounts = accountsData.map((accountData) {
          return PaymentAccount.fromMap(accountData);
        }).toList();
      } else {
        _paymentAccounts = [];
      }
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> addPaymentAccount(PaymentAccount account, String userId) async {
    // If this is set as default, remove default from others
    if (account.isDefault) {
      for (var acc in _paymentAccounts) {
        acc.isDefault = false;
      }
    }
    _paymentAccounts.add(account);
    await _firebaseService.addPaymentAccount(userId, account);
    notifyListeners();
  }

  Future<void> removePaymentAccount(String id, String userId) async {
    List<PaymentAccount> matching =
        _paymentAccounts.where((account) => account.id == id).toList();
    if (matching.isNotEmpty) {
      PaymentAccount removedAccount = matching.first;
      _paymentAccounts.remove(removedAccount);
      // If the removed account was default, set the first remaining account as default
      if (removedAccount.isDefault && _paymentAccounts.isNotEmpty) {
        _paymentAccounts.first.isDefault = true;
        await _firebaseService.setDefaultPaymentAccount(
            userId, _paymentAccounts.first.id);
      }
      await _firebaseService.removePaymentAccount(userId, id);
    }
    notifyListeners();
  }

  Future<void> setDefaultAccount(String id, String userId) async {
    for (var account in _paymentAccounts) {
      account.isDefault = account.id == id;
    }
    await _firebaseService.setDefaultPaymentAccount(userId, id);
    notifyListeners();
  }

  PaymentAccount? getDefaultAccountForType(String type) {
    try {
      return _paymentAccounts.firstWhere(
        (account) => account.type == type && account.isDefault,
      );
    } catch (e) {
      return null;
    }
  }

  List<PaymentAccount> getAccountsByType(String type) {
    return _paymentAccounts.where((account) => account.type == type).toList();
  }

  bool hasAccountForType(String type) {
    return _paymentAccounts.any((account) => account.type == type);
  }
}
