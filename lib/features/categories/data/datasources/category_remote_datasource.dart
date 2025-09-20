import 'dart:convert';

import 'package:exibook_app/core/constants/api_url.dart';
import 'package:exibook_app/core/utils/datasource_utils.dart';
import 'package:exibook_app/features/books/data/models/book_summary_model.dart';
import 'package:exibook_app/features/books/domain/entities/book_summary.dart';
import 'package:exibook_app/features/categories/data/models/category_model.dart';
import 'package:http/http.dart' as http show Client;

class CategoryRemoteDataSource {
  final http.Client client;

  CategoryRemoteDataSource({required this.client});

  Future<List<CategoryModel>> fetchCategories() async {
    final response = await client.get(
      Uri.parse("${ApiUrl.env}${ApiUrl.categories}"),
    );
    DataSourceUtils.handleResponse(response);

    final List<dynamic> jsonCategories = jsonDecode(response.body);
    return jsonCategories
        .map((jsonCategory) => CategoryModel.fromJson(jsonCategory))
        .toList();
  }

  Future<List<BookSummary>> fetchBooksByCategorySlug(final String slug) async {
    final response = await client.get(
      Uri.parse("${ApiUrl.env}${ApiUrl.categories}/$slug/books"),
    );
    DataSourceUtils.handleResponse(response);

    final List<dynamic> jsonBooks = jsonDecode(response.body);
    return jsonBooks
        .map((jsonBook) => BookSummaryModel.fromJson(jsonBook))
        .toList();
  }
}
