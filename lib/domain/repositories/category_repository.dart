import 'package:exibook_app/domain/entities/book_detail.dart';
import 'package:exibook_app/domain/entities/book_summary.dart';
import 'package:exibook_app/domain/entities/category.dart';

abstract class CategoryRepository {
  Future<List<Category>> getCategories();

  Future<List<BookSummary>> getBooksByCategorySlug(final String slug);
}
