import 'package:dio/dio.dart';

class DioClient {
  late final Dio _dio;

  static final DioClient _instance = DioClient._private();

  DioClient._private() {
    _dio = Dio()
      ..options.baseUrl = "https://dummyjson.com/"
      ..options.sendTimeout = Duration(seconds: 15)
      ..options.receiveTimeout = Duration(seconds: 15)
      ..options.connectTimeout = Duration(seconds: 15);
  }

  factory DioClient () => _instance;

  Future<Response> get({
    required String path,
    Map<String, dynamic>? data,
  }) async {
    try {
      final response = await _dio.get(path);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> post({
    required String path,
    required Map<String, dynamic> data,
  }) async {

    try {
      final response = await _dio.post(path, data: data);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
