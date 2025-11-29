import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:kenz_cake/core/color.dart';
import 'package:kenz_cake/providers/cart_provider.dart';
import 'package:kenz_cake/providers/favorites_provider.dart';
import 'package:kenz_cake/providers/auth_provider.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    super.initState();
    // Load favorites once when the widget is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      if (authProvider.isAuthenticated && authProvider.user != null) {
        Provider.of<FavoritesProvider>(context, listen: false)
            .loadFavorites(authProvider.user!.uid);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Favorit',
          style: TextStyle(color: mainColor),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: mainColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<FavoritesProvider>(
        builder: (context, favoritesProvider, child) {
          final authProvider =
              Provider.of<AuthProvider>(context, listen: false);
          if (favoritesProvider.favorites.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 100, color: Colors.grey),
                  SizedBox(height: 20),
                  Text(
                    'Belum ada favorit',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: favoritesProvider.favorites.length,
            itemBuilder: (context, index) {
              final cake = favoritesProvider.favorites[index];
              return Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.all(16),
                  leading: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: cake.bgColor.withValues(),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(cake.image),
                  ),
                  title: Text(cake.name),
                  subtitle: Text('Rp${cake.price}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.shopping_cart, color: mainColor),
                        onPressed: () {
                          if (authProvider.isAuthenticated &&
                              authProvider.user != null) {
                            context
                                .read<CartProvider>()
                                .addItem(cake, authProvider.user!.uid);
                            Fluttertoast.showToast(
                              msg: 'Ditambahkan ke keranjang',
                              backgroundColor: mainColor,
                            );
                          } else {
                            Fluttertoast.showToast(
                              msg: 'Silakan login terlebih dahulu',
                              backgroundColor: Colors.red,
                            );
                          }
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.favorite, color: mainColor),
                        onPressed: () {
                          if (authProvider.isAuthenticated &&
                              authProvider.user != null) {
                            favoritesProvider.toggleFavorite(
                                cake, authProvider.user!.uid);
                            Fluttertoast.showToast(
                              msg: 'Dihapus dari favorit',
                              backgroundColor: mainColor,
                            );
                          } else {
                            Fluttertoast.showToast(
                              msg: 'Silakan login terlebih dahulu',
                              backgroundColor: Colors.red,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
