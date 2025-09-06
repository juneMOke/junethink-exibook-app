import 'dart:convert';

import 'package:exibook_app/data/models/category_model.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/api_url.dart';
import '../../core/utils/datasource_utils.dart';
import '../../domain/entities/book_summary.dart';
import '../models/book_summary_model.dart';

class CategoryRemoteDataSource {
  late final http.Client client;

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
