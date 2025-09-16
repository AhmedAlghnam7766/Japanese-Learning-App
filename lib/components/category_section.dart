import 'package:flutter/material.dart';

// the home screen category
class CategorySection extends StatelessWidget {
  const CategorySection({
    super.key,
    required this.backGroundColor,
    required this.title,
    required this.changeScreen,
  });
  final Color backGroundColor;
  final String title;
  final VoidCallback changeScreen;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: changeScreen,
      child: Container(
        padding: const EdgeInsets.only(left: 16),
        alignment: Alignment.centerLeft,
        color: backGroundColor,
        height: 70,
        width: double.infinity,
        child: Text(
          title,
          style: const TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
    );
  }
}
