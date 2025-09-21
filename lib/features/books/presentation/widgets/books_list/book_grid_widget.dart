import 'package:exibook_app/features/books/domain/entities/book_summary.dart';
import 'package:exibook_app/features/books/presentation/widgets/books_list/book_item_widget.dart';
import 'package:flutter/material.dart';

class BookGridWidget extends StatelessWidget {
  final List<BookSummary> books;

  const BookGridWidget({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 12,
        childAspectRatio: 7 / 10,
      ),
      itemCount: books.length,
      padding: EdgeInsets.all(12),
      itemBuilder: (_, index) => BookItemWidget(book: books[index]),
    );
  }
}
