part of 'book_detail_bloc.dart';

sealed class BookDetailEvent extends Equatable {
  const BookDetailEvent();
}

final class FetchBookDetailEvent extends BookDetailEvent {
  final String slug;

  const FetchBookDetailEvent({required this.slug});

  @override
  List<Object?> get props => [slug];
}
