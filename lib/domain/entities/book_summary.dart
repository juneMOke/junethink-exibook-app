class BookSummary {
  final String title;
  final String subtitle;
  final String slug;
  final String summary;
  final String coverUrl;
  final int priceCents;
  final String currency;
  final List<String> authors;

  const BookSummary({
    required this.title,
    required this.subtitle,
    required this.slug,
    required this.summary,
    required this.coverUrl,
    required this.priceCents,
    required this.currency,
    required this.authors,
  });
}
