import 'package:exibook_app/features/categories/domain/entities/category.dart';

class CategoryModel extends Category {
  const CategoryModel({required super.name, required super.slug});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      name: (json['name']).toString(),
      slug: (json['slug']).toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'slug': slug};
  }
}
