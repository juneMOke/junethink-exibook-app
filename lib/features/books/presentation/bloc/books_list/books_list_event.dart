part of 'books_list_bloc.dart';

sealed class BooksListEvent extends Equatable {
  const BooksListEvent();
}

final class FetchBooksEvent extends BooksListEvent {
  const FetchBooksEvent();

  @override
  List<Object?> get props => [];
}
