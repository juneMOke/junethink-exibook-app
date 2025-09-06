class BookDetail {
  final String title;
  final String subtitle;
  final String slug;
  final String summary;
  final String description;
  final String language;
  final String isbn;
  final DateTime publishDate;
  final int pageCount;
  final String coverUrl;
  final int priceCents;
  final String currency;
  final String status;

  const BookDetail({
    required this.title,
    required this.subtitle,
    required this.slug,
    required this.summary,
    required this.description,
    required this.language,
    required this.isbn,
    required this.publishDate,
    required this.pageCount,
    required this.coverUrl,
    required this.priceCents,
    required this.currency,
    required this.status,
  });
}
