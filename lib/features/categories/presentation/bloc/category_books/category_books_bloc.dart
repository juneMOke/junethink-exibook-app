import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:exibook_app/features/books/domain/entities/book_summary.dart';
import 'package:exibook_app/features/categories/domain/usecases/get_category_books.dart';

part 'category_books_event.dart';
part 'category_books_state.dart';

class CategoryBooksBloc extends Bloc<CategoryBooksEvent, CategoryBooksState> {
  final GetCategoryBooks _getCategoryBooks;

  CategoryBooksBloc({required GetCategoryBooks getCategoryBooks})
    : _getCategoryBooks = getCategoryBooks,
      super(CategoryBooksInitialState()) {
    on<FetchCategoryBooksEvent>(_onFetchCategoriesEventEmitted);
  }

  Future<void> _onFetchCategoriesEventEmitted(event, emit) async {
    emit(CategoryBooksLoadingState());
    try {
      final books = await _getCategoryBooks.call(event.categorySlug);
      emit(CategoryBooksLoadedState(books: books));
    } catch (e) {
      emit(CategoryBooksErrorState(message: e.toString()));
    }
  }
}
