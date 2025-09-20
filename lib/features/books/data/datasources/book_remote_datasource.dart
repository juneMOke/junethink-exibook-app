import 'dart:convert';

import 'package:exibook_app/core/constants/api_url.dart';
import 'package:exibook_app/core/utils/datasource_utils.dart';
import 'package:exibook_app/features/books/data/models/book_detail_model.dart';
import 'package:exibook_app/features/books/data/models/book_summary_model.dart';
import 'package:http/http.dart' as http;

class BookRemoteDataSource {
  final http.Client client;

  BookRemoteDataSource({required this.client});

  Future<List<BookSummaryModel>> fetchBooks() async {
    final response = await client.get(
      Uri.parse("${ApiUrl.env}${ApiUrl.books}"),
    );
    DataSourceUtils.handleResponse(response);

    final List<dynamic> jsonList = jsonDecode(response.body);
    return jsonList
        .map((e) => BookSummaryModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<BookDetailModel> fetchBookDetail(final String slug) async {
    final response = await client.get(
      Uri.parse("${ApiUrl.env}${ApiUrl.book}/$slug"),
    );
    DataSourceUtils.handleResponse(response);

    final Map<String, dynamic> jsonMap = jsonDecode(response.body);
    return BookDetailModel.fromJson(jsonMap);
  }
}
