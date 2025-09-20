part of 'navigation_bloc.dart';

sealed class NavigationState extends Equatable {
  final int index;

  const NavigationState({required this.index});

  @override
  List<Object> get props => [index];
}

final class NavigationBooksState extends NavigationState {
  const NavigationBooksState({required super.index});
}

final class NavigationCategoriesState extends NavigationState {
  const NavigationCategoriesState({required super.index});
}

final class NavigationBooksSearchState extends NavigationState {
  const NavigationBooksSearchState({required super.index});
}

final class NavigationProfilState extends NavigationState {
  const NavigationProfilState({required super.index});
}

final class NavigationSettingsState extends NavigationState {
  const NavigationSettingsState({required super.index});
}