import 'package:exibook_app/features/books/presentation/bloc/books_list/books_list_bloc.dart';
import 'package:exibook_app/features/books/presentation/widgets/books_list/book_grid_widget.dart';
import 'package:exibook_app/features/books/presentation/widgets/books_list/book_list_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BooksListBloc, BooksListState>(
      builder: (context, state) {
        if (state is BooksListLoadingState) {
          return BookListLoadingWidget();
        } else if (state is BooksListLoadedState) {
          return BookGridWidget(books: state.books);
        } else if (state is BooksListErrorState) {
          return const Center(child: Text("Erreur ors du chargement"));
        }
        return const SizedBox.shrink();
      },
    );
  }
}
