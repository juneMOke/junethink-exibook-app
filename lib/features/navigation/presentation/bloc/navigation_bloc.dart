import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'navigation_event.dart';
part 'navigation_state.dart';

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  NavigationBloc() : super(NavigationCategoriesState(index: 0)) {
    on<NavigationToBooksEvent>(_onNavigationToBooksEventHandler);
    on<NavigationToCategoriesEvent>(_onNavigationToCategoriesEventHandler);
    on<NavigationToProfilEvent>(_onNavigationToProfilEventHandler);
    on<NavigationToBookSearchEvent>(_onNavigationToBookSearchEventHandler);
    on<NavigationToSettingEvent>(_onNavigationToSettingEventHandler);
  }

  void _onNavigationToBooksEventHandler(event, emit) {
    emit(NavigationBooksState(index: event.index));
  }

  void _onNavigationToCategoriesEventHandler(event, emit) {
    emit(NavigationCategoriesState(index: event.index));
  }

  void _onNavigationToProfilEventHandler(event, emit) {
    emit(NavigationProfilState(index: event.index));
  }

  void _onNavigationToBookSearchEventHandler(event, emit) {
    emit(NavigationBooksSearchState(index: event.index));
  }

  void _onNavigationToSettingEventHandler(event, emit) {
    emit(NavigationSettingsState(index: event.index));
  }
}
