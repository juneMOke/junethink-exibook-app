

import 'package:exibook_app/features/books/domain/entities/book_summary.dart';
import 'package:exibook_app/features/categories/data/datasources/category_remote_datasource.dart';
import 'package:exibook_app/features/categories/domain/entities/category.dart';
import 'package:exibook_app/features/categories/domain/repositories/category_repository.dart';

class CategoryRepositoryImpl extends CategoryRepository {
  final CategoryRemoteDataSource _categoryRemoteDataSource;

  CategoryRepositoryImpl(this._categoryRemoteDataSource);

  @override
  Future<List<Category>> getCategories() async {
    return _categoryRemoteDataSource.fetchCategories();
  }

  @override
  Future<List<BookSummary>> getBooksByCategorySlug(String slug) async {
    return _categoryRemoteDataSource.fetchBooksByCategorySlug(slug);
  }
}
