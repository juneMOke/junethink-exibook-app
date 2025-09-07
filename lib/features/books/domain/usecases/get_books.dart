import 'package:exibook_app/features/books/domain/entities/book_summary.dart';
import 'package:exibook_app/features/books/domain/repositories/book_repository.dart';

class GetBooks {
  final BookRepository _bookRepository;

  const GetBooks({required BookRepository bookRepository})
      : _bookRepository = bookRepository;

  Future<List<BookSummary>> call() async {
    return _bookRepository.getBooks();
  }
}
