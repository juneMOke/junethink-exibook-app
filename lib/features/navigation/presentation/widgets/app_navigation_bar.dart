import 'package:exibook_app/features/books/presentation/bloc/books_list/books_list_bloc.dart';
import 'package:exibook_app/features/categories/presentation/bloc/category_list/category_list_bloc.dart';
import 'package:exibook_app/features/navigation/presentation/bloc/navigation_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../assets/l10n/app_localizations.dart';

class AppNavigationBar extends StatelessWidget {
  const AppNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NavigationBloc, NavigationState>(
      listener: (context, state) =>
          emitEventAccordingToSelectedNav(state, context),
      builder: (context, state) => _buildNavigationBar(state.index, context),
    );
  }

  void emitEventAccordingToSelectedNav(
    NavigationState state,
    BuildContext context,
  ) {
    if (state is NavigationCategoriesState) {
      context.read<CategoryListBloc>().add(FetchCategoriesEvent());
    } else if (state is NavigationBooksState) {
      context.read<BooksListBloc>().add(FetchBooksEvent());
    } else if (state is NavigationBooksSearchState) {
    } else if (state is NavigationProfilState) {
    } else {}
  }

  NavigationBar _buildNavigationBar(int currentIndex, BuildContext context) {
    return NavigationBar(
      destinations: getNavItems(context),
      selectedIndex: currentIndex,
      onDestinationSelected: (index) => _emitNavigationEvent(index, context),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      animationDuration: Duration(milliseconds: 1000),
    );
  }

  List<Widget> getNavItems(context) {
    return [
      NavigationDestination(
        icon: Icon(Icons.home),
        label: AppLocalizations.of(context)!.categoriesTab,
      ),
      NavigationDestination(
        icon: Icon(Icons.book),
        label: AppLocalizations.of(context)!.booksTab,
      ),
      NavigationDestination(
        icon: const Icon(Icons.search),
        label: AppLocalizations.of(context)!.searchTab,
      ),
      NavigationDestination(
        icon: const Icon(Icons.person),
        label: AppLocalizations.of(context)!.profileTab,
      ),
      NavigationDestination(
        icon: const Icon(Icons.settings),
        label: AppLocalizations.of(context)!.settingsTab,
      ),
    ];
  }

  void _emitNavigationEvent(int index, BuildContext context) {
    if (index == 0) {
      context.read<NavigationBloc>().add(
        NavigationToCategoriesEvent(index: index),
      );
    } else if (index == 1) {
      context.read<NavigationBloc>().add(NavigationToBooksEvent(index: index));
    } else if (index == 2) {
      context.read<NavigationBloc>().add(
        NavigationToBookSearchEvent(index: index),
      );
    } else if (index == 3) {
      context.read<NavigationBloc>().add(NavigationToProfilEvent(index: index));
    } else {
      context.read<NavigationBloc>().add(
        NavigationToSettingEvent(index: index),
      );
    }
  }
}
