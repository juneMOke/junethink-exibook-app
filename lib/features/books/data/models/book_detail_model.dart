import 'package:exibook_app/features/books/domain/entities/book_detail.dart';

class BookDetailModel extends BookDetail {
  const BookDetailModel({
    required super.title,
    required super.subtitle,
    required super.slug,
    required super.summary,
    required super.description,
    required super.language,
    required super.isbn,
    required super.publishDate,
    required super.pageCount,
    required super.coverUrl,
    required super.priceCents,
    required super.currency,
    required super.status,
  });

  factory BookDetailModel.fromJson(Map<String, dynamic> json) {
    DateTime parseDate(dynamic v) {
      if (v is DateTime) return v;
      if (v is String) {
        try {
          return DateTime.parse(v);
        } catch (_) {
          // try as milliseconds since epoch string
          final asInt = int.tryParse(v);
          if (asInt != null) {
            return DateTime.fromMillisecondsSinceEpoch(asInt);
          }
        }
      }
      if (v is int) {
        // assume milliseconds since epoch
        return DateTime.fromMillisecondsSinceEpoch(v);
      }
      return DateTime.fromMillisecondsSinceEpoch(0);
    }

    int parseInt(dynamic v) {
      if (v is int) return v;
      if (v is double) return v.round();
      if (v is String) return int.tryParse(v) ?? 0;
      return 0;
    }

    return BookDetailModel(
      title: (json['title']).toString(),
      subtitle: (json['subtitle'] ?? '').toString(),
      slug: (json['slug'] ?? '').toString(),
      summary: (json['summary'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      language: (json['language'] ?? 'fr').toString(),
      isbn: (json['isbn'] ?? '').toString(),
      publishDate: parseDate(json['publish_date'] ?? 0),
      pageCount: parseInt(json['page_count'] ?? 0),
      coverUrl: (json['cover_url'] ?? '').toString(),
      priceCents: parseInt(json['price_cents'] ?? 0),
      currency: (json['currency'] ?? 'USD').toString(),
      status: (json['status'] ?? 'unknown').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'subtitle': subtitle,
      'slug': slug,
      'summary': summary,
      'description': description,
      'language': language,
      'isbn': isbn,
      'publishDate': publishDate.toIso8601String(),
      'pageCount': pageCount,
      'coverUrl': coverUrl,
      'priceCents': priceCents,
      'currency': currency,
      'status': status,
    };
  }
}
