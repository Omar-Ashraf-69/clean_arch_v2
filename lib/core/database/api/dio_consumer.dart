import 'package:clean_arch_v2/core/database/api/api_consumer.dart';
import 'package:clean_arch_v2/core/database/api/end_points.dart';
import 'package:clean_arch_v2/core/errors/expentions.dart';
import 'package:dio/dio.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;

  DioConsumer({required this.dio}) {
    dio.options.baseUrl = EndPoints.baseUrl;
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
      ),
    );
  }

  @override
  Future<dynamic> get(
    String path, {
    data,
    Map<String, dynamic>? quearyParam,
  }) async {
    try {
      final response = await dio.get(
        path,
        data: data,
        queryParameters: quearyParam,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioException(e);
    }
  }

  @override
  Future<dynamic> post(
    String path, {
    data,
    Map<String, dynamic>? quearyParam,
    bool isFormData = false,
  }) async {
    throw UnimplementedError();
  }

  @override
  Future<dynamic> patch(
    String path, {
    data,
    Map<String, dynamic>? quearyParam,
    bool isFormData = false,
  }) async {
    throw UnimplementedError();
  }

  @override
  Future<dynamic> delete(
    String path, {
    data,
    Map<String, dynamic>? quearyParam,
    bool isFormData = false,
  }) async {
    throw UnimplementedError();
  }
}
