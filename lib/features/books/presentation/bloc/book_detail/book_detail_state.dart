part of 'book_detail_bloc.dart';

sealed class BookDetailState extends Equatable {
  const BookDetailState();

  @override
  List<Object> get props => [];
}

final class BookDetailInitialState extends BookDetailState {}

final class BookDetailLoadingState extends BookDetailState {}

final class BookDetailLoadedState extends BookDetailState {
  final BookDetail detail;

  const BookDetailLoadedState({required this.detail});

  @override
  List<Object> get props => [detail];
}

final class BookDetailErrorState extends BookDetailState {
  final String message;

  const BookDetailErrorState({required this.message});

  @override
  List<Object> get props => [message];
}
