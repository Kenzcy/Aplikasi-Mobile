import 'package:flutter/material.dart';
import 'package:kenz_cake/data/category.dart';

class CategoryButton extends StatelessWidget {
  final Categories category;
  final int selectedIndex;
  final int index;
  final VoidCallback onTap;

  const CategoryButton({
    required this.category,
    required this.selectedIndex,
    required this.index,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    bool isSelected = index == selectedIndex;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.blue
              : Colors.white, // Assuming mainColor is blue, adjust if needed
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 4),
          ],
        ),
        child: Text(
          category.name,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
