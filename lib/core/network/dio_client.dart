import 'package:dio/dio.dart';

class DioClient {
  DioClient._();
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.example.com/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      responseType: ResponseType.json,
    ),
  );

  static Dio get instance => _dio;
}
