import 'package:exibook_app/features/categories/domain/entities/category.dart';
import 'package:flutter/material.dart';

class CategoryItemWidget extends StatelessWidget {
  final Category category;
  final int index;

  const CategoryItemWidget({super.key, required this.category, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.primaries[index % Colors.primaries.length],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          category.slug.toUpperCase(),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
