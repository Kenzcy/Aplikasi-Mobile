import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'firebase_options.dart';

import 'page/splash_screen.dart';
import 'page/home_page.dart';
import 'page/login_page.dart';
import 'page/signup_page.dart';
import 'page/walkthrough_screen.dart';

import 'providers/cart_provider.dart';
import 'providers/favorites_provider.dart';
import 'package:kenz_cake/providers/delivery_provider.dart';
import 'package:kenz_cake/providers/payment_provider.dart';
import 'package:kenz_cake/providers/auth_provider.dart';
import 'package:kenz_cake/providers/order_provider.dart';
import 'core/firebase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Gunakan konfigurasi dari firebase_options.dart
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize Firebase Analytics
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  await analytics.logAppOpen();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  final firebaseService = FirebaseService();
  await firebaseService.initializeCakesData();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // AuthProvider dibuat terlebih dahulu
        ChangeNotifierProvider(create: (_) => AuthProvider()),

        // Provider yang TIDAK bergantung pada AuthProvider
        ChangeNotifierProvider(create: (_) => PaymentProvider()),

        // Provider yang bergantung pada AuthProvider
        ChangeNotifierProxyProvider<AuthProvider, CartProvider>(
          create: (context) =>
              CartProvider(Provider.of<AuthProvider>(context, listen: false)),
          update: (context, authProvider, cartProvider) {
            if (cartProvider == null) {
              return CartProvider(authProvider);
            }
            // Update jika diperlukan
            return cartProvider;
          },
        ),

        ChangeNotifierProxyProvider<AuthProvider, FavoritesProvider>(
          create: (context) => FavoritesProvider(
              Provider.of<AuthProvider>(context, listen: false)),
          update: (context, authProvider, favoritesProvider) {
            if (favoritesProvider == null) {
              return FavoritesProvider(authProvider);
            }
            // Update jika diperlukan
            return favoritesProvider;
          },
        ),

        ChangeNotifierProxyProvider<AuthProvider, DeliveryProvider>(
          create: (context) => DeliveryProvider(
              Provider.of<AuthProvider>(context, listen: false)),
          update: (context, authProvider, deliveryProvider) {
            if (deliveryProvider == null) {
              return DeliveryProvider(authProvider);
            }
            // Update jika diperlukan
            return deliveryProvider;
          },
        ),

        ChangeNotifierProxyProvider<AuthProvider, OrderProvider>(
          create: (context) =>
              OrderProvider(Provider.of<AuthProvider>(context, listen: false)),
          update: (context, authProvider, orderProvider) {
            if (orderProvider == null) {
              return OrderProvider(authProvider);
            }
            // Update jika diperlukan
            return orderProvider;
          },
        ),
      ],
      child: MaterialApp(
        title: 'Kenz Cake',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/home': (context) => const HomePage(),
          '/login': (context) => const LoginPage(),
          '/signup': (context) => const SignupPage(),
          '/walkthrough': (context) => const WalkthroughScreen(),
        },
      ),
    );
  }
}
