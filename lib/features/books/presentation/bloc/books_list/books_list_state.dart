part of 'books_list_bloc.dart';

sealed class BooksListState extends Equatable {
  const BooksListState();

  @override
  List<Object> get props => [];
}

final class BooksListInitialState extends BooksListState {}

final class BooksListLoadingState extends BooksListState {}

final class BooksListLoadedState extends BooksListState {
  final List<BookSummary> books;

  const BooksListLoadedState({required this.books});

  @override
  List<Object> get props => books;
}

final class BooksListErrorState extends BooksListState {
  final String message;

  const BooksListErrorState({required this.message});

  @override
  List<Object> get props => [message];
}
