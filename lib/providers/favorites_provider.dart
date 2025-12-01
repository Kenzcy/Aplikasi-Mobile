import 'package:flutter/material.dart';
import 'package:kenz_cake/data/items.dart';
import 'package:kenz_cake/core/firebase_service.dart';
import 'package:kenz_cake/models/review.dart';
import 'package:kenz_cake/providers/auth_provider.dart';

class FavoritesProvider with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  final AuthProvider _authProvider;
  final List<Cakes> _favorites = [];
  bool _isLoading = false;

  FavoritesProvider(this._authProvider) {
    _authProvider.addListener(_onUserChanged);
  }

  void _onUserChanged() {
    if (_authProvider.isAuthenticated && _authProvider.user != null) {
      loadFavorites(_authProvider.user!.uid);
    } else {
      _favorites.clear();
      notifyListeners();
    }
  }

  List<Cakes> get favorites => _favorites;
  bool get isLoading => _isLoading;

  bool isFavorite(Cakes cake) {
    return _favorites.any((item) => item.name == cake.name);
  }

  void loadFavorites(String userId) {
    _isLoading = true;
    notifyListeners();

    _firebaseService.getFavoritesStream(userId).listen((snapshot) {
      if (snapshot.exists) {
        final data = snapshot.data() as Map<String, dynamic>;
        final favoritesData =
            List<Map<String, dynamic>>.from(data['favorites'] ?? []);

        _favorites.clear();
        for (final favData in favoritesData) {
          final reviews =
              (favData['reviews'] as List<dynamic>).map((reviewData) {
            return Review(
              userName: reviewData['userName'],
              rating: reviewData['rating'].toDouble(),
              comment: reviewData['comment'],
              date: DateTime.parse(reviewData['date']),
            );
          }).toList();

          final cake = Cakes(
            name: favData['name'],
            flavour: favData['flavour'],
            image: favData['image'],
            price: favData['price'],
            bgColor: Color(favData['bgColor']),
            description: favData['description'],
            rating: favData['rating'].toDouble(),
            reviews: reviews,
          );
          _favorites.add(cake);
        }
      } else {
        _favorites.clear();
      }
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> toggleFavorite(Cakes cake, String userId) async {
    if (isFavorite(cake)) {
      _favorites.removeWhere((item) => item.name == cake.name);
      await _firebaseService.removeFromFavorites(userId, cake.name);
    } else {
      _favorites.add(cake);
      await _firebaseService.addToFavorites(userId, cake);
    }
    notifyListeners();
  }
}
