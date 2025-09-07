import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:exibook_app/features/books/domain/entities/book_summary.dart';
import 'package:exibook_app/features/books/domain/usecases/get_books.dart';

part 'books_list_event.dart';
part 'books_list_state.dart';

class BooksListBloc extends Bloc<BooksListEvent, BooksListState> {
  final GetBooks _getBooks;

  BooksListBloc({required GetBooks getBooks})
      : _getBooks = getBooks,
        super(BooksListInitialState()) {
    on<FetchBooksEvent>(_onFetchBooksEventEmitted);
  }

  Future<void> _onFetchBooksEventEmitted(event, emit) async {
    emit(BooksListLoadingState());
    try {
      final books = await _getBooks.call();
      emit(BooksListLoadedState(books: books));
    } catch (e) {
      emit(BooksListErrorState(message: e.toString()));
    }
  }
}
