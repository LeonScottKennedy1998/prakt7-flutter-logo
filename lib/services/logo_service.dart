import 'package:dio/dio.dart';
import '../models/logo.dart';

class LogoService {
  final Dio dio;

  LogoService({required this.dio});

  Future<List<Logo>> searchLogos(String companyName) async {
    if (companyName.isEmpty) {
      return [];
    }

    try {
      final response = await dio.get(
        'logo',
        queryParameters: {'name': companyName},
      );

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => Logo.fromJson(json)).toList();
      } else {
        throw Exception('Не удалось загрузить логотипы');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return Exception('Превышено время ожидания соединения');
      case DioExceptionType.receiveTimeout:
        return Exception('Превышено время ожидания ответа');
      case DioExceptionType.badResponse:
        if (e.response?.statusCode == 404) {
          return Exception('Компания не найдена');
        }
        return Exception('Ошибка сервера: ${e.response?.statusCode}');
      default:
        return Exception('Произошла ошибка: ${e.message}');
    }
  }
}