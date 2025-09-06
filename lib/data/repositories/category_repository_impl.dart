import 'package:exibook_app/domain/entities/category.dart';
import 'package:exibook_app/domain/repositories/category_repository.dart';

import '../../domain/entities/book_summary.dart';
import '../datasources/category_remote_datasource.dart';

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
