part of 'category_list_bloc.dart';

sealed class CategoryListState extends Equatable {
  const CategoryListState();

  @override
  List<Object> get props => [];
}

final class CategoryListInitialState extends CategoryListState {}

final class CategoryListLoadingState extends CategoryListState {}

final class CategoryListLoadedState extends CategoryListState {
  final List<Category> categories;

  const CategoryListLoadedState({required this.categories});

  @override
  List<Object> get props => categories;
}

final class CategoryListErrorState extends CategoryListState {
  final String message;

  const CategoryListErrorState({required this.message});

  @override
  List<Object> get props => [message];
}
