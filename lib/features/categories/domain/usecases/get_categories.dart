import 'package:exibook_app/features/categories/domain/entities/category.dart';
import 'package:exibook_app/features/categories/domain/repositories/category_repository.dart';

class GetCategories {
  final CategoryRepository _categoryRepository;

  const GetCategories({required CategoryRepository categoryRepository})
    : _categoryRepository = categoryRepository;

  Future<List<Category>> call() async {
    return _categoryRepository.getCategories();
  }
}
