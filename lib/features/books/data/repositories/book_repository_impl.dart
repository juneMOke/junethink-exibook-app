

import 'package:exibook_app/features/books/data/datasources/book_remote_datasource.dart';
import 'package:exibook_app/features/books/domain/entities/book_detail.dart';
import 'package:exibook_app/features/books/domain/entities/book_summary.dart';
import 'package:exibook_app/features/books/domain/repositories/book_repository.dart';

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