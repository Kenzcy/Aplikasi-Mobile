import 'package:flutter/material.dart';
import 'package:kenz_cake/core/color.dart';

class StarRating extends StatelessWidget {
  final double rating;
  const StarRating({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(children: List.generate(5, (index) => buildStar(index)));
  }

  Widget buildStar(int index) {
    int fullStars = rating.floor();
    double fractional = rating - fullStars;
    bool hasHalf = fractional >= 0.5;

    Icon icon;
    if (index < fullStars) {
      icon = Icon(
        Icons.star,
        color: ratingC,
      );
    } else if (index == fullStars && hasHalf) {
      icon = Icon(
        Icons.star_half,
        color: ratingC,
      );
    } else {
      icon = Icon(
        Icons.star,
        color: gray02,
      );
    }
    return icon;
  }
}
