import 'package:exibook_app/domain/entities/book_detail.dart';
import 'package:exibook_app/domain/entities/book_summary.dart';
import 'package:exibook_app/domain/repositories/book_repository.dart';

import '../datasources/book_remote_datasource.dart';

class BookRepositoryImpl extends BookRepository {
  final BookRemoteDataSource _bookRemoteDataSource;

  BookRepositoryImpl(this._bookRemoteDataSource);
  
  @override
  Future<BookDetail> getBookDetail({required String slug}) async {
    return _bookRemoteDataSource.fetchBookDetail(slug);
  }

  @override
  Future<List<BookSummary>> getBooks() async {
    return _bookRemoteDataSource.fetchBooks();
  }
  
}