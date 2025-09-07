import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:exibook_app/features/categories/domain/entities/category.dart';
import 'package:exibook_app/features/categories/domain/usecases/get_categories.dart';

part 'category_list_event.dart';
part 'category_list_state.dart';

class CategoryListBloc extends Bloc<CategoryListEvent, CategoryListState> {
  final GetCategories _getCategories;

  CategoryListBloc({required GetCategories getCategories})
    : _getCategories = getCategories,
      super(CategoryListInitialState()) {
    on<FetchCategoriesEvent>(_onFetchCategoriesEventEmitted);
  }

  Future<void> _onFetchCategoriesEventEmitted(event, emit) async {
    emit(CategoryListLoadingState());
    try {
      final categories = await _getCategories.call();
      emit(CategoryListLoadedState(categories: categories));
    } catch (e) {
      emit(CategoryListErrorState(message: e.toString()));
    }
  }
}
