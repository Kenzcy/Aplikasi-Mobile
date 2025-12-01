import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:provider/provider.dart';
import 'package:kenz_cake/core/color.dart';
import 'package:kenz_cake/data/category.dart';
import 'package:kenz_cake/data/items.dart';
import 'package:kenz_cake/page/cart_page.dart';
import 'package:kenz_cake/page/details_page.dart';
import 'package:kenz_cake/page/favorites_page.dart';
import 'package:kenz_cake/page/settings_page.dart';
import 'package:kenz_cake/providers/cart_provider.dart';
import 'package:kenz_cake/providers/favorites_provider.dart';
import 'package:kenz_cake/widget/category_btn.dart';
import 'package:kenz_cake/widget/item_card.dart';
import 'package:kenz_cake/page/chat_page.dart';
import 'package:kenz_cake/widget/item_list_card.dart';
import 'package:kenz_cake/page/purchase_details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> with TickerProviderStateMixin {
  final _advancedDrawerController = AdvancedDrawerController();
  int selectIndex = 0;
  late AnimationController _animationController;
  late TabController _tabController;
  List<Cakes> filteredCakes = [];
  bool isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredCakes = cakes;
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    )..forward();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdvancedDrawer(
      backdrop: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [mainColor, accent1],
          ),
        ),
      ),
      controller: _advancedDrawerController,
      animationCurve: Curves.easeInOut,
      animationDuration: Duration(milliseconds: 300),
      animateChildDecoration: true,
      rtlOpening: false,
      disabledGestures: false,
      childDecoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      drawer: _buildDrawer(),
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: Column(
            children: [
              _buildAppBar(),
              Expanded(
                child: CustomScrollView(
                  physics: BouncingScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (!isSearching) ...[
                              Text(
                                'Temukan',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w300,
                                  color: Colors.black54,
                                ),
                              ),
                              Text(
                                'Kesukaan Kalian',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: mainColor,
                                ),
                              ),
                            ],
                            SizedBox(height: 20),
                            _buildSearchBar(),
                            const SizedBox(height: 20),
                            _buildCategories(),
                          ],
                        ),
                      ),
                    ),
                    SliverFillRemaining(
                      child: TabBarView(
                        controller: _tabController,
                        children: [_buildGridView(), _buildListView()],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: Stack(
          children: [
            Positioned(
              bottom: 0,
              right: 0,
              child: FloatingActionButton(
                onPressed: () {
                  _tabController.animateTo(_tabController.index == 0 ? 1 : 0);
                },
                backgroundColor: mainColor,
                child: AnimatedIcon(
                  color: Colors.white,
                  icon: AnimatedIcons.view_list,
                  progress: _tabController.animation!,
                ),
              ),
            ),
            Positioned(
              bottom: 70,
              right: 0,
              child: FloatingActionButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ChatPage()),
                  );
                },
                backgroundColor: mainColor,
                child: Icon(
                  Icons.chat,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: _handleMenuButtonPressed,
            icon: ValueListenableBuilder<AdvancedDrawerValue>(
              valueListenable: _advancedDrawerController,
              builder: (_, value, __) {
                return AnimatedIcon(
                  icon: AnimatedIcons.menu_close,
                  progress: AlwaysStoppedAnimation(value.visible ? 1.0 : 0.0),
                  color: mainColor,
                );
              },
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SettingsPage()),
            ),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: accent2,
              child: ClipOval(
                child: Image.asset('assets/kosong.jpg', fit: BoxFit.cover),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(), blurRadius: 10),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            isSearching = value.isNotEmpty;
            filteredCakes = cakes.where((cake) {
              return cake.name.toLowerCase().contains(value.toLowerCase()) ||
                  cake.flavour.toLowerCase().contains(value.toLowerCase());
            }).toList();
          });
        },
        decoration: InputDecoration(
          hintText: 'Cari kue...',
          prefixIcon: Icon(Icons.search, color: mainColor),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(right: 8),
            child: CategoryButton(
              category: categories[index],
              selectedIndex: selectIndex,
              index: index,
              onTap: () {
                setState(() {
                  selectIndex = index;
                  filteredCakes = getFilteredCakes(
                    categories[index].tag,
                    cakes,
                  );
                  _animationController.reset();
                  _animationController.forward();
                });
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: filteredCakes.length,
      itemBuilder: (context, index) {
        return OpenContainer(
          // openColor: Colors.transparent,
          closedColor: pink02,
          // middleColor: Colors.transparent,
          transitionDuration: Duration(milliseconds: 500),
          openBuilder: (context, _) => DetailPage(cake: filteredCakes[index]),
          closedBuilder: (context, openContainer) => Hero(
            tag: 'cake_${filteredCakes[index].name}',
            child: ItemCard(cake: filteredCakes[index], onTap: openContainer),
          ),
        );
      },
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: filteredCakes.length,
      itemBuilder: (context, index) {
        return OpenContainer(
          // openColor: Colors.transparent,
          closedColor: pink02,
          // middleColor: Colors.transparent,
          transitionDuration: Duration(milliseconds: 500),
          openBuilder: (context, _) => DetailPage(cake: filteredCakes[index]),
          closedBuilder: (context, openContainer) => Hero(
            tag: 'cake_list_${filteredCakes[index].name}',
            child: ItemListCard(
              cake: filteredCakes[index],
              onTap: openContainer,
            ),
          ),
        );
      },
    );
  }

  Widget _buildDrawer() {
    return SafeArea(
      child: ListTileTheme(
        textColor: Colors.white,
        iconColor: Colors.white,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: 128.0,
              height: 128.0,
              margin: EdgeInsets.only(top: 24.0, bottom: 64.0),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Colors.white70,
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                'assets/images/cap_cake.png',
                fit: BoxFit.cover,
              ),
            ),
            ListTile(
              onTap: () {
                // Close drawer and refresh home page
                _advancedDrawerController.hideDrawer();
                setState(() {
                  selectIndex = 0;
                  filteredCakes = cakes;
                  _searchController.clear();
                  isSearching = false;
                });
              },
              leading: Icon(Icons.home),
              title: Text('Beranda'),
            ),
            ListTile(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FavoritesPage()),
              ),
              leading: Icon(Icons.favorite),
              title: Text('Favorit'),
              trailing: Consumer<FavoritesProvider>(
                builder: (context, provider, child) {
                  return provider.favorites.isEmpty
                      ? SizedBox.shrink()
                      : CircleAvatar(
                          radius: 12,
                          backgroundColor: mainColor,
                          child: Text(
                            provider.favorites.length.toString(),
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        );
                },
              ),
            ),
            ListTile(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CartPage()),
              ),
              leading: Icon(Icons.shopping_cart),
              title: Text('Keranjang'),
              trailing: Consumer<CartProvider>(
                builder: (context, provider, child) {
                  return provider.items.isEmpty
                      ? SizedBox.shrink()
                      : CircleAvatar(
                          radius: 12,
                          backgroundColor: mainColor,
                          child: Text(
                            provider.itemCount.toString(),
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        );
                },
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PurchaseDetailsPage()),
                );
              },
              leading: const Icon(Icons.receipt_long),
              title: const Text('Rincian Pembelian'),
            ),
            ListTile(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsPage()),
              ),
              leading: Icon(Icons.settings),
              title: Text('Pengaturan'),
            ),
            Spacer(),
            DefaultTextStyle(
              style: TextStyle(fontSize: 12, color: Colors.white54),
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 16.0),
                child: Text('Terms of Service | Privacy Policy'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleMenuButtonPressed() {
    _advancedDrawerController.showDrawer();
  }
}
