import 'package:exibook_app/features/books/domain/entities/book_summary.dart';
import 'package:exibook_app/features/categories/domain/entities/category.dart';

abstract class CategoryRepository {
  Future<List<Category>> getCategories();

  Future<List<BookSummary>> getBooksByCategorySlug(final String slug);
}
