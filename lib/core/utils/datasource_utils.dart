import 'dart:io';

import 'package:http/http.dart' as http;

import '../errors/datasource_exceptions.dart';

class DataSourceUtils {
  static void handleResponse(http.Response response) {
    switch (response.statusCode) {
      case HttpStatus.ok:
        return;
      case HttpStatus.unauthorized:
        throw DataFetchingUnAuthorizeException(message: response.body);
      case HttpStatus.notFound:
        throw DataFetchingNotFoundException(message: response.body);
      default:
        throw DataFetchingException(message: response.body);
    }
  }
}
