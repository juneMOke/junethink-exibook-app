class DataFetchingException implements Exception {
  final String message;

  DataFetchingException({required this.message});
}

class DataFetchingUnAuthorizeException implements Exception {
  final String message;

  DataFetchingUnAuthorizeException({required this.message});
}

class DataFetchingNotFoundException implements Exception {
  final String message;

  DataFetchingNotFoundException({required this.message});
}
