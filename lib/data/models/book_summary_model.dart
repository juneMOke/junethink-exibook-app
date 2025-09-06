import '../../domain/entities/book_summary.dart';

class BookSummaryModel extends BookSummary {

  const BookSummaryModel({
    required super.title,
    required super.subtitle,
    required super.slug,
    required super.summary,
    required super.coverUrl,
    required super.priceCents,
    required super.currency,
    required super.authors,
  });

  factory BookSummaryModel.fromJson(Map<String, dynamic> json) {
    List<dynamic>? authorsRaw = json['authors'];
    final authors = (authorsRaw ?? [])
        .map((e) => e?.toString() ?? '')
        .where((e) => e.isNotEmpty)
        .toList();

    int parseInt(dynamic v) {
      if (v is int) return v;
      if (v is double) return v.round();
      if (v is String) {
        return int.tryParse(v) ?? 0;
      }
      return 0;
    }

    return BookSummaryModel(
      title: (json['title']).toString(),
      subtitle: (json['subtitle']).toString(),
      slug: (json['slug']).toString(),
      summary: (json['summary']).toString(),
      coverUrl: (json['coverUrl']).toString(),
      priceCents: parseInt(json['price_cents']),
      currency: (json['currency'] ?? 'USD').toString(),
      authors: authors,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'subtitle': subtitle,
      'slug': slug,
      'summary': summary,
      'coverUrl': coverUrl,
      'priceCents': priceCents,
      'currency': currency,
      'authors': authors,
    };
  }
}
