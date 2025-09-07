import 'package:exibook_app/features/books/domain/entities/book_detail.dart';
import 'package:exibook_app/features/books/domain/repositories/book_repository.dart';

class GetBookDetail {
  final BookRepository _bookRepository;

  const GetBookDetail({required BookRepository bookRepository})
      : _bookRepository = bookRepository;

  Future<BookDetail> call(String slug) async {
    return _bookRepository.getBookDetail(slug: slug);
  }
}
