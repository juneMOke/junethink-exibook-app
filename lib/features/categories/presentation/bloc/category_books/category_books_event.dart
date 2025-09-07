part of 'category_books_bloc.dart';

sealed class CategoryBooksEvent extends Equatable {
  const CategoryBooksEvent();
}

final class FetchCategoryBooksEvent extends CategoryBooksEvent {
  final String categorySlug;

  const FetchCategoryBooksEvent({required this.categorySlug});

  @override
  List<Object?> get props => [categorySlug];
}
