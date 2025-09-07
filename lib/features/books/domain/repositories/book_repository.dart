import 'package:exibook_app/features/books/domain/entities/book_detail.dart';
import 'package:exibook_app/features/books/domain/entities/book_summary.dart';

abstract class BookRepository {
  Future<List<BookSummary>> getBooks();

  Future<BookDetail> getBookDetail({required String slug});
}
