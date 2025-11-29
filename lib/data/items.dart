import 'package:flutter/material.dart';
import 'package:kenz_cake/core/color.dart';
import 'package:kenz_cake/models/review.dart';

class Cakes {
  final String name;
  final String flavour;
  final String image;
  final int price;
  final Color bgColor;
  final String description;
  final double rating;
  final List<Review> reviews;

  const Cakes({
    required this.name,
    required this.flavour,
    required this.image,
    required this.price,
    required this.bgColor,
    required this.description,
    required this.rating,
    required this.reviews,
  });
}

List<Cakes> cakes = [
  Cakes(
    name: 'Three Layer Cake',
    flavour: 'Vanilla & Cream',
    image:
        'assets/images/3-layer-cake-birthday-cake-cupcake-bakery-wedding-cake-christmas-cake-cake-cream-child.png',
    price: 189990,
    bgColor: pink01,
    description:
        'Delightful three-layer cake perfect for special occasions. Features smooth cream and elegant decorations.',
    rating: 4.7,
    reviews: [
      Review(
        userName: 'Sarah Johnson',
        rating: 5.0,
        comment:
            'Absolutely delicious! The cream was so smooth and the cake was perfectly moist.',
        date: DateTime(2024, 1, 15),
      ),
      Review(
        userName: 'Mike Chen',
        rating: 4.5,
        comment: 'Great cake for my daughter\'s birthday. Everyone loved it!',
        date: DateTime(2024, 1, 10),
      ),
    ],
  ),
  Cakes(
    name: 'Watercolor Cake',
    flavour: 'Assorted',
    image:
        'assets/images/assorted-cakes-illustration-birthday-cake-watercolor-painting-wedding-cake-watercolor-cake-watercolor-leaves-painted.png',
    price: 249990,
    bgColor: accent2,
    description:
        'Artistic watercolor-style cake with beautiful hand-painted designs. A true masterpiece for any celebration.',
    rating: 4.9,
    reviews: [
      Review(
        userName: 'Emma Wilson',
        rating: 5.0,
        comment:
            'The watercolor design is absolutely stunning! Worth every penny.',
        date: DateTime(2024, 1, 20),
      ),
    ],
  ),
  Cakes(
    name: 'Birthday Special',
    flavour: 'Mixed',
    image:
        'assets/images/birthday-cake-bakery-black-forest-gateau-wedding-cake-ice-cream-cake-wedding-cake-cream-baked-goods.png',
    price: 199990,
    bgColor: pink03,
    description:
        'Special birthday cake with mixed flavors and festive decorations.',
    rating: 4.8,
    reviews: [
      Review(
        userName: 'John Smith',
        rating: 4.5,
        comment: 'Perfect for my son\'s birthday party. The kids loved it!',
        date: DateTime(2024, 1, 18),
      ),
    ],
  ),
  Cakes(
    name: 'Wedding Special',
    flavour: 'Strawberry & Chocolate',
    image:
        'assets/images/birthday-cake-wedding-cake-chocolate-cake-strawberry-cream-cake-black-forest-gateau-cake-coffee-birthday-cake-wedding-cake.png',
    price: 299990,
    bgColor: accent1,
    description: 'Elegant wedding cake with strawberry and chocolate layers.',
    rating: 4.9,
    reviews: [
      Review(
        userName: 'Lisa Brown',
        rating: 5.0,
        comment:
            'Our wedding cake was perfect! Everyone complimented how beautiful it looked.',
        date: DateTime(2024, 1, 12),
      ),
    ],
  ),
  Cakes(
    name: 'Premium Chocolate',
    flavour: 'Dark Chocolate',
    image: 'assets/images/black_chocholate_cake.png',
    price: 169990,
    bgColor: pink02,
    description:
        'Rich dark chocolate cake with premium cocoa and smooth ganache finish.',
    rating: 4.6,
    reviews: [
      Review(
        userName: 'David Lee',
        rating: 4.0,
        comment:
            'Very rich and chocolatey. A bit too sweet for my taste, but good quality.',
        date: DateTime(2024, 1, 8),
      ),
    ],
  ),
  Cakes(
    name: 'Black Forest Gateau',
    flavour: 'Chocolate Cherry',
    image:
        'assets/images/black-forest-cake-birthday-cake-chocolate-cake-christmas-cake-fruitcake-wedding-cake-birthday-cake-cream-food.png',
    price: 179990,
    bgColor: accent2,
    description:
        'Classic Black Forest cake with layers of chocolate, cherries, and whipped cream.',
    rating: 4.8,
    reviews: [
      Review(
        userName: 'Maria Garcia',
        rating: 5.0,
        comment:
            'Authentic Black Forest cake! The cherries were fresh and the chocolate was perfect.',
        date: DateTime(2024, 1, 5),
      ),
    ],
  ),
  Cakes(
    name: 'Cheesecake Supreme',
    flavour: 'Mixed Berries',
    image:
        'assets/images/cheesecake-chocolate-cake-strawberry-cream-cake-shortcake-swiss-roll-dessert-cake-food-recipe.png',
    price: 209990,
    bgColor: pink01,
    description:
        'Creamy cheesecake topped with fresh mixed berries and a graham cracker crust.',
    rating: 4.7,
    reviews: [
      Review(
        userName: 'Tom Anderson',
        rating: 4.5,
        comment: 'Creamy and delicious! The berries added a nice tartness.',
        date: DateTime(2024, 1, 3),
      ),
    ],
  ),
  Cakes(
    name: 'Chocolate Brownie',
    flavour: 'Double Chocolate',
    image:
        'assets/images/chocolate-cake-birthday-cake-sponge-cake-chocolate-brownie-torte-cake-platter-food-baking.png',
    price: 229990,
    bgColor: accent1,
    description:
        'Decadent chocolate brownie cake with fudgy center and chocolate ganache.',
    rating: 4.9,
    reviews: [
      Review(
        userName: 'Anna Taylor',
        rating: 5.0,
        comment: 'Best chocolate cake I\'ve ever had! So fudgy and rich.',
        date: DateTime(2024, 1, 1),
      ),
    ],
  ),
  Cakes(
    name: 'Frutti di Bosco',
    flavour: 'Forest Fruits',
    image:
        'assets/images/chocolate-cake-birthday-cake-tart-bakery-cheesecake-fruit-cake-cream-frutti-di-bosco.png',
    price: 189990,
    bgColor: pink03,
    description:
        'Elegant fruit cake with fresh forest berries and light cream filling.',
    rating: 4.8,
    reviews: [
      Review(
        userName: 'Robert Martinez',
        rating: 4.5,
        comment:
            'Fresh berries and light cream make this cake refreshing and delicious.',
        date: DateTime(2023, 12, 28),
      ),
    ],
  ),
  Cakes(
    name: 'Chocolate Truffle',
    flavour: 'Dark Chocolate',
    image:
        'assets/images/chocolate-cake-chocolate-truffle-chocolate-cake-black-forest-gateau-birthday-cake-bakery-delicious-cakes-food-cake-decorating.png',
    price: 169990,
    bgColor: accent2,
    description:
        'Luxurious chocolate truffle cake with rich chocolate layers and decorative finish.',
    rating: 4.6,
    reviews: [
      Review(
        userName: 'Jennifer Davis',
        rating: 4.0,
        comment: 'Very rich chocolate flavor. Good for chocolate lovers.',
        date: DateTime(2023, 12, 25),
      ),
    ],
  ),
  Cakes(
    name: 'Dripping Ganache',
    flavour: 'Chocolate',
    image:
        'assets/images/chocolate-cake-ganache-dripping-cake-torte-cake-decorating-cake-cream-food.png',
    price: 39990,
    bgColor: pink02,
    description:
        'Stunning chocolate cake with perfectly dripped ganache decoration.',
    rating: 4.5,
    reviews: [
      Review(
        userName: 'Chris Wilson',
        rating: 4.5,
        comment: 'The ganache drip is beautiful! Cake was moist and delicious.',
        date: DateTime(2023, 12, 22),
      ),
    ],
  ),
  Cakes(
    name: 'Ice Cream Cake',
    flavour: 'Mixed',
    image:
        'assets/images/chocolate-cake-ice-cream-cake-cupcake-birthday-cake-cake-cream-food.png',
    price: 49990,
    bgColor: accent1,
    description: 'Delicious ice cream cake perfect for summer celebrations.',
    rating: 4.7,
    reviews: [
      Review(
        userName: 'Amanda White',
        rating: 5.0,
        comment: 'Perfect for hot summer days! So refreshing and tasty.',
        date: DateTime(2023, 12, 20),
      ),
    ],
  ),
  Cakes(
    name: 'Classic Cupcake',
    flavour: 'Vanilla',
    image:
        'assets/images/cupcake-birthday-cake-icing-cake-candle-cream-food.png',
    price: 149990,
    bgColor: pink02,
    description: 'Perfect individual cupcakes with classic vanilla frosting.',
    rating: 4.5,
    reviews: [
      Review(
        userName: 'Kevin Johnson',
        rating: 4.0,
        comment: 'Classic and reliable. Good for any occasion.',
        date: DateTime(2023, 12, 18),
      ),
    ],
  ),
  Cakes(
    name: 'Wedding Layer Cake',
    flavour: 'Mixed',
    image:
        'assets/images/layer-cake-wedding-cake-sugar-cake-torte-wedding-cake-baking-cake-decorating.png',
    price: 179990,
    bgColor: pink03,
    description:
        'Multi-layered wedding cake with intricate designs and premium ingredients.',
    rating: 4.7,
    reviews: [
      Review(
        userName: 'Rachel Green',
        rating: 4.5,
        comment:
            'Beautiful multi-layer cake. Perfect centerpiece for our wedding.',
        date: DateTime(2023, 12, 15),
      ),
    ],
  ),
  Cakes(
    name: 'Birthday Special',
    flavour: 'Vanilla',
    image:
        'assets/images/one-sliced-white-happy-birthday-cake-illustration-birthday-cake-cake-in-cream-food.png',
    price: 189990,
    bgColor: accent2,
    description:
        'Festive birthday cake with colorful decorations and sprinkles.',
    rating: 4.9,
    reviews: [
      Review(
        userName: 'Mark Thompson',
        rating: 5.0,
        comment: 'Made my birthday special! The decorations were adorable.',
        date: DateTime(2023, 12, 12),
      ),
    ],
  ),
  Cakes(
    name: 'Chocolate Fudge',
    flavour: 'Chocolate',
    image:
        'assets/images/slice-of-chocolate-cake-chocolate-cake-sachertorte-birthday-cake-fudge-cake-chocolate-cake-baked-goods-food.png',
    price: 159990,
    bgColor: pink01,
    description:
        'Rich chocolate fudge cake with ganache frosting and chocolate shavings.',
    rating: 4.6,
    reviews: [
      Review(
        userName: 'Sophie Clark',
        rating: 4.5,
        comment: 'Fudgy and delicious! Perfect chocolate indulgence.',
        date: DateTime(2023, 12, 10),
      ),
    ],
  ),
  Cakes(
    name: 'Strawberry Delight',
    flavour: 'Strawberry',
    image: 'assets/images/strawberry_cake.png',
    price: 399990,
    bgColor: accent2,
    description:
        'Fresh strawberry cake with cream cheese frosting and real fruit pieces.',
    rating: 5.0,
    reviews: [
      Review(
        userName: 'Daniel Rodriguez',
        rating: 5.0,
        comment: 'Fresh strawberries make this cake amazing! Highly recommend.',
        date: DateTime(2023, 12, 8),
      ),
    ],
  ),
  Cakes(
    name: 'Classic White Cake',
    flavour: 'Vanilla',
    image: 'assets/images/white_cake.png',
    price: 299990,
    bgColor: pink01,
    description:
        'Traditional white cake with smooth frosting and elegant decorations.',
    rating: 4.8,
    reviews: [
      Review(
        userName: 'Olivia Martinez',
        rating: 4.5,
        comment: 'Classic white cake done right. Elegant and delicious.',
        date: DateTime(2023, 12, 5),
      ),
    ],
  ),
  Cakes(
    name: 'White Wedding Cake',
    flavour: 'Vanilla',
    image:
        'assets/images/white-icing-covered-cake-on-white-plate-chocolate-cake-sponge-cake-mousse-frosting-icing-carrot-cake-bolo-cream-food.png',
    price: 299990,
    bgColor: pink01,
    description:
        'Elegant white wedding cake with delicate frosting and multiple tiers. Perfect for your special day.',
    rating: 4.8,
    reviews: [
      Review(
        userName: 'James Wilson',
        rating: 5.0,
        comment: 'Our wedding cake was stunning! Everyone loved it.',
        date: DateTime(2023, 12, 3),
      ),
    ],
  ),
];
