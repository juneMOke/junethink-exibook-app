import 'package:exibook_app/features/categories/domain/entities/category.dart';
import 'package:flutter/material.dart';

import 'category_item_widget.dart';

class CategoryGridWidget extends StatelessWidget {
  final List<Category> categories;

  const CategoryGridWidget({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 150,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) =>
            CategoryItemWidget(category: categories[index], index: index),
      ),
    );
  }
}
