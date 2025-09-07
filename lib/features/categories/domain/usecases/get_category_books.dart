import 'package:exibook_app/features/books/domain/entities/book_summary.dart';
import 'package:exibook_app/features/categories/domain/repositories/category_repository.dart';

class GetCategoryBooks {
  final CategoryRepository _categoryRepository;

  const GetCategoryBooks({
    required CategoryRepository categoryRepository,
  }) : _categoryRepository = categoryRepository;

  Future<List<BookSummary>> call(categorySlug) {
    return _categoryRepository.getBooksByCategorySlug(categorySlug);
  }
}