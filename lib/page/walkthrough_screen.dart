import 'package:flutter/material.dart';

class WalkthroughScreen extends StatefulWidget {
  const WalkthroughScreen({super.key});

  @override
  WalkthroughScreenState createState() => WalkthroughScreenState();
}

class WalkthroughScreenState extends State<WalkthroughScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> walkthrough = [
    {
      'title': 'Welcome to Kenz Cake',
      'subtitle': 'Discover the most delicious cakes and desserts',
      'image': 'assets/images/cap_cake.png',
    },
    {
      'title': 'Choose Your Favorite',
      'subtitle': 'Browse through our wide selection of handcrafted cakes',
      'image':
          'assets/images/chocolate-cake-ganache-dripping-cake-torte-cake-decorating-cake-cream-food.png',
    },
    {
      'title': 'Fast Delivery',
      'subtitle': 'Get your cake delivered fresh and on time',
      'image': 'assets/images/white_cake.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: walkthrough.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      walkthrough[index]['image']!,
                      height: 250,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 40),
                    Text(
                      walkthrough[index]['title']!,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      walkthrough[index]['subtitle']!,
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),

          // Skip Button
          Positioned(
            top: 40,
            right: 20,
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
              child: const Text(
                "Skip",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),

          // Back Button (Only show if not on first page)
          if (_currentPage > 0)
            Positioned(
              bottom: 20,
              left: 20,
              child: ElevatedButton(
                onPressed: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.ease,
                  );
                },
                child: const Text('Back'),
              ),
            ),

          // Next or Get Started Button
          Positioned(
            bottom: 20,
            right: 20,
            child: ElevatedButton(
              onPressed: () {
                if (_currentPage == walkthrough.length - 1) {
                  Navigator.pushReplacementNamed(context, '/login');
                } else {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.ease,
                  );
                }
              },
              child: Text(_currentPage == walkthrough.length - 1
                  ? 'Get Started'
                  : 'Next'),
            ),
          ),
        ],
      ),
    );
  }
}
