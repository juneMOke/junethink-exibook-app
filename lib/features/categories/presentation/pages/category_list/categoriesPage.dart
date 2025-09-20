import 'package:exibook_app/features/categories/presentation/bloc/category_list/category_list_bloc.dart';
import 'package:exibook_app/features/categories/presentation/widgets/category_list/category_grid_widget.dart';
import 'package:exibook_app/features/categories/presentation/widgets/category_list/category_list_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryListBloc, CategoryListState>(
      builder: (context, state) {
        if (state is CategoryListLoadingState) {
          return CategoryListLoadingWidget();
        } else if (state is CategoryListLoadedState) {
          return CategoryGridWidget(categories: state.categories);
        } else if (state is CategoryListErrorState) {
          return const Center(child: Text("Erreur ors du chargement"));
        }
        return const SizedBox.shrink();
      },
    );
  }
}
