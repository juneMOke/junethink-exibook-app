part of 'category_books_bloc.dart';

sealed class CategoryBooksState extends Equatable {
  const CategoryBooksState();

  @override
  List<Object> get props => [];
}

final class CategoryBooksInitialState extends CategoryBooksState {

}

final class CategoryBooksLoadingState extends CategoryBooksState {}

final class CategoryBooksLoadedState extends CategoryBooksState {
  final List<BookSummary> books;

  const CategoryBooksLoadedState({required this.books});

  @override
  List<Object> get props => books;
}

final class CategoryBooksErrorState extends CategoryBooksState {
  final String message;

  const CategoryBooksErrorState({required this.message});

  @override
  List<Object> get props => [message];
}
