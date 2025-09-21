import 'package:exibook_app/features/books/domain/entities/book_summary.dart';
import 'package:flutter/material.dart';

class BookItemWidget extends StatelessWidget {
  final BookSummary book;

  const BookItemWidget({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Column(
        children: [
          _buildBookImage(),
          _buildBookTitle(),
          _buildBookAuthors(),
        ],
      ),
    );
  }

  Expanded _buildBookImage() {
    return Expanded(
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(8),
            child: AspectRatio(
              aspectRatio: 7 / 10,
              child: Image.network(
                book.coverUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey.shade300,
                  child: Icon(Icons.book, size: 40, color: Colors.grey),
                ),
              ),
            ),
          ),
        );
  }

  Padding _buildBookAuthors() {
    return Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Text(
            book.authors.join(", "),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
  }

  Padding _buildBookTitle() {
    return Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Text(
            book.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        );
  }
}
