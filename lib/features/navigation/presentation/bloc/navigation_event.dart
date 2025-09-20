part of 'navigation_bloc.dart';

sealed class NavigationEvent extends Equatable {
  final int index;

  const NavigationEvent({required this.index});

  @override
  List<Object> get props => [index];
}

final class NavigationToBooksEvent extends NavigationEvent {
  const NavigationToBooksEvent({required super.index});
}

final class NavigationToCategoriesEvent extends NavigationEvent {
  const NavigationToCategoriesEvent({required super.index});
}

final class NavigationToBookSearchEvent extends NavigationEvent {
  const NavigationToBookSearchEvent({required super.index});
}

final class NavigationToProfilEvent extends NavigationEvent {
  const NavigationToProfilEvent({required super.index});
}

final class NavigationToSettingEvent extends NavigationEvent {
  const NavigationToSettingEvent({required super.index});
}
