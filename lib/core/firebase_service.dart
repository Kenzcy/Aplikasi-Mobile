import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kenz_cake/models/cart_item.dart';
import 'package:kenz_cake/models/delivery_address.dart';
import 'package:kenz_cake/models/payment_account.dart';
import 'package:kenz_cake/data/items.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  FirebaseAuth get auth => _auth;
  User? get currentUser => _auth.currentUser;

  // Authentication methods
  Future<UserCredential> signInWithEmailAndPassword(
      String email, String password) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<UserCredential> createUserWithEmailAndPassword(
      String email, String password) {
    return _auth.createUserWithEmailAndPassword(
        email: email, password: password);
  }

  Future<UserCredential> signInWithGoogle() async {
    final GoogleSignIn googleSignIn = GoogleSignIn();
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
    if (googleUser == null) {
      throw FirebaseAuthException(
          code: 'ERROR_ABORTED_BY_USER', message: 'Sign in aborted by user');
    }
    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;
    final AuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    return await _auth.signInWithCredential(credential);
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      // ignore sign-out errors from FirebaseAuth but log for debugging
      // ignore: avoid_print
      print('FirebaseAuth.signOut error: $e');
    }
    try {
      await GoogleSignIn().signOut();
    } catch (e) {
      // ignore sign-out errors from GoogleSignIn but log for debugging
      // ignore: avoid_print
      print('GoogleSignIn.signOut error: $e');
    }
  }

  // Cakes data methods
  Future<void> initializeCakesData() async {
    final cakesCollection = _firestore.collection('cakes');
    final snapshot = await cakesCollection.get();

    if (snapshot.docs.isEmpty) {
      // Migrate static data to Firestore
      for (final cake in cakes) {
        await cakesCollection.add({
          'name': cake.name,
          'flavour': cake.flavour,
          'image': cake.image,
          'price': cake.price,
          'bgColor': cake.bgColor.toARGB32(), // Store color as int
          'description': cake.description,
          'rating': cake.rating,
          'reviews': cake.reviews
              .map((review) => {
                    'userName': review.userName,
                    'rating': review.rating,
                    'comment': review.comment,
                    'date': review.date.toIso8601String(),
                  })
              .toList(),
        });
      }
    }
  }

  Stream<QuerySnapshot> getCakesStream() {
    return _firestore.collection('cakes').snapshots();
  }

  // Cart methods
  Future<void> addToCart(String userId, CartItem item) async {
    final cartRef = _firestore.collection('user_cart').doc(userId);
    final cartDoc = await cartRef.get();

    if (cartDoc.exists) {
      final cartData = cartDoc.data() as Map<String, dynamic>;
      final items = List<Map<String, dynamic>>.from(cartData['items'] ?? []);

      final existingIndex = items.indexWhere((i) => i['name'] == item.name);
      if (existingIndex != -1) {
        items[existingIndex]['quantity'] = item.quantity;
      } else {
        items.add({
          'id': item.id,
          'name': item.name,
          'image': item.image,
          'price': item.price,
          'quantity': item.quantity,
        });
      }

      await cartRef.update({'items': items});
    } else {
      await cartRef.set({
        'items': [
          {
            'id': item.id,
            'name': item.name,
            'image': item.image,
            'price': item.price,
            'quantity': item.quantity,
          }
        ],
      });
    }
  }

  Future<void> updateCartItemQuantity(
      String userId, String itemName, int quantity) async {
    final cartRef = _firestore.collection('user_cart').doc(userId);
    final cartDoc = await cartRef.get();

    if (cartDoc.exists) {
      final cartData = cartDoc.data() as Map<String, dynamic>;
      final items = List<Map<String, dynamic>>.from(cartData['items'] ?? []);

      final itemIndex = items.indexWhere((i) => i['name'] == itemName);
      if (itemIndex != -1) {
        if (quantity > 0) {
          items[itemIndex]['quantity'] = quantity;
        } else {
          items.removeAt(itemIndex);
        }
        await cartRef.update({'items': items});
      }
    }
  }

  Future<void> removeFromCart(String userId, String itemName) async {
    final cartRef = _firestore.collection('user_cart').doc(userId);
    final cartDoc = await cartRef.get();

    if (cartDoc.exists) {
      final cartData = cartDoc.data() as Map<String, dynamic>;
      final items = List<Map<String, dynamic>>.from(cartData['items'] ?? []);

      items.removeWhere((i) => i['name'] == itemName);
      await cartRef.update({'items': items});
    }
  }

  Future<void> clearCart(String userId) async {
    await _firestore.collection('user_cart').doc(userId).delete();
  }

  Stream<DocumentSnapshot> getCartStream(String userId) {
    return _firestore.collection('user_cart').doc(userId).snapshots();
  }

  // Favorites methods
  Future<void> addToFavorites(String userId, Cakes cake) async {
    final favRef = _firestore.collection('user_favorites').doc(userId);
    final favDoc = await favRef.get();

    if (favDoc.exists) {
      final favData = favDoc.data() as Map<String, dynamic>;
      final favorites =
          List<Map<String, dynamic>>.from(favData['favorites'] ?? []);

      final existingIndex = favorites.indexWhere((f) => f['name'] == cake.name);
      if (existingIndex == -1) {
        favorites.add({
          'name': cake.name,
          'flavour': cake.flavour,
          'image': cake.image,
          'price': cake.price,
          'bgColor': cake.bgColor.toARGB32(),
          'description': cake.description,
          'rating': cake.rating,
          'reviews': cake.reviews
              .map((review) => {
                    'userName': review.userName,
                    'rating': review.rating,
                    'comment': review.comment,
                    'date': review.date.toIso8601String(),
                  })
              .toList(),
        });
        await favRef.update({'favorites': favorites});
      }
    } else {
      await favRef.set({
        'favorites': [
          {
            'name': cake.name,
            'flavour': cake.flavour,
            'image': cake.image,
            'price': cake.price,
            'bgColor': cake.bgColor.toARGB32(),
            'description': cake.description,
            'rating': cake.rating,
            'reviews': cake.reviews
                .map((review) => {
                      'userName': review.userName,
                      'rating': review.rating,
                      'comment': review.comment,
                      'date': review.date.toIso8601String(),
                    })
                .toList(),
          }
        ],
      });
    }
  }

  Future<void> removeFromFavorites(String userId, String cakeName) async {
    final favRef = _firestore.collection('user_favorites').doc(userId);
    final favDoc = await favRef.get();

    if (favDoc.exists) {
      final favData = favDoc.data() as Map<String, dynamic>;
      final favorites =
          List<Map<String, dynamic>>.from(favData['favorites'] ?? []);

      favorites.removeWhere((f) => f['name'] == cakeName);
      await favRef.update({'favorites': favorites});
    }
  }

  Stream<DocumentSnapshot> getFavoritesStream(String userId) {
    return _firestore.collection('user_favorites').doc(userId).snapshots();
  }

  // Payment methods
  Future<void> addPaymentAccount(String userId, PaymentAccount account) async {
    final paymentRef =
        _firestore.collection('user_payment_accounts').doc(userId);
    final paymentDoc = await paymentRef.get();

    if (paymentDoc.exists) {
      final paymentData = paymentDoc.data() as Map<String, dynamic>;
      final accounts =
          List<Map<String, dynamic>>.from(paymentData['accounts'] ?? []);

      // If setting as default, remove default from others
      if (account.isDefault) {
        for (var acc in accounts) {
          acc['isDefault'] = false;
        }
      }

      accounts.add(account.toMap());
      await paymentRef.update({'accounts': accounts});
    } else {
      await paymentRef.set({
        'accounts': [account.toMap()],
      });
    }
  }

  Future<void> removePaymentAccount(String userId, String accountId) async {
    final paymentRef =
        _firestore.collection('user_payment_accounts').doc(userId);
    final paymentDoc = await paymentRef.get();

    if (paymentDoc.exists) {
      final paymentData = paymentDoc.data() as Map<String, dynamic>;
      final accounts =
          List<Map<String, dynamic>>.from(paymentData['accounts'] ?? []);

      accounts.removeWhere((acc) => acc['id'] == accountId);

      // If removed account was default, set first remaining as default
      if (accounts.isNotEmpty && !accounts.any((acc) => acc['isDefault'])) {
        accounts.first['isDefault'] = true;
      }

      await paymentRef.update({'accounts': accounts});
    }
  }

  Future<void> setDefaultPaymentAccount(String userId, String accountId) async {
    final paymentRef =
        _firestore.collection('user_payment_accounts').doc(userId);
    final paymentDoc = await paymentRef.get();

    if (paymentDoc.exists) {
      final paymentData = paymentDoc.data() as Map<String, dynamic>;
      final accounts =
          List<Map<String, dynamic>>.from(paymentData['accounts'] ?? []);

      for (var acc in accounts) {
        acc['isDefault'] = acc['id'] == accountId;
      }

      await paymentRef.update({'accounts': accounts});
    }
  }

  Stream<DocumentSnapshot> getPaymentAccountsStream(String userId) {
    return _firestore
        .collection('user_payment_accounts')
        .doc(userId)
        .snapshots();
  }

  // Delivery address methods
  Future<void> addDeliveryAddress(
      String userId, DeliveryAddress address) async {
    final deliveryRef =
        _firestore.collection('user_delivery_addresses').doc(userId);
    final deliveryDoc = await deliveryRef.get();
    if (deliveryDoc.exists) {
      final deliveryData = deliveryDoc.data() as Map<String, dynamic>;
      final addresses =
          List<Map<String, dynamic>>.from(deliveryData['addresses'] ?? []);
      // If setting as default, remove default from others
      if (address.isDefault) {
        for (var addr in addresses) {
          addr['isDefault'] = false;
        }
      }
      addresses.add(address.toMap());
      await deliveryRef.update({'addresses': addresses});
    } else {
      await deliveryRef.set({
        'addresses': [address.toMap()],
      });
    }
  }

  Future<void> removeDeliveryAddress(String userId, String addressId) async {
    final deliveryRef =
        _firestore.collection('user_delivery_addresses').doc(userId);
    final deliveryDoc = await deliveryRef.get();

    if (deliveryDoc.exists) {
      final deliveryData = deliveryDoc.data() as Map<String, dynamic>;
      final addresses =
          List<Map<String, dynamic>>.from(deliveryData['addresses'] ?? []);

      addresses.removeWhere((addr) => addr['id'] == addressId);

      // If removed address was default, set first remaining as default
      if (addresses.isNotEmpty && !addresses.any((addr) => addr['isDefault'])) {
        addresses.first['isDefault'] = true;
      }

      await deliveryRef.update({'addresses': addresses});
    }
  }

  Future<void> setDefaultDeliveryAddress(
      String userId, String addressId) async {
    final deliveryRef =
        _firestore.collection('user_delivery_addresses').doc(userId);
    final deliveryDoc = await deliveryRef.get();

    if (deliveryDoc.exists) {
      final deliveryData = deliveryDoc.data() as Map<String, dynamic>;
      final addresses =
          List<Map<String, dynamic>>.from(deliveryData['addresses'] ?? []);

      for (var addr in addresses) {
        addr['isDefault'] = addr['id'] == addressId;
      }

      await deliveryRef.update({'addresses': addresses});
    }
  }

  Future<void> updateDeliveryAddress(
      String userId, DeliveryAddress updatedAddress) async {
    final deliveryRef =
        _firestore.collection('user_delivery_addresses').doc(userId);
    final deliveryDoc = await deliveryRef.get();

    if (deliveryDoc.exists) {
      final deliveryData = deliveryDoc.data() as Map<String, dynamic>;
      List<Map<String, dynamic>> addresses =
          List<Map<String, dynamic>>.from(deliveryData['addresses'] ?? []);

      final index =
          addresses.indexWhere((addr) => addr['id'] == updatedAddress.id);
      if (index != -1) {
        // If the updated address is set as default, ensure others are not
        if (updatedAddress.isDefault) {
          for (var i = 0; i < addresses.length; i++) {
            if (i != index) {
              addresses[i]['isDefault'] = false;
            }
          }
        }
        addresses[index] = updatedAddress.toMap();
        await deliveryRef.update({'addresses': addresses});
      } else {
        // Handle case where address to update is not found (e.g., log error)
        // ignore: avoid_print
        print('Address with ID ${updatedAddress.id} not found for update.');
      }
    }
  }

  Stream<DocumentSnapshot> getDeliveryAddressesStream(String userId) {
    return _firestore
        .collection('user_delivery_addresses')
        .doc(userId)
        .snapshots();
  }
}
