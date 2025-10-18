import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio);

  Future<Map<String, dynamic>> getCharacters(int page, {String? name}) async {
    try {
      final queryParameters = {
        'page': page,
        if (name != null && name.isNotEmpty) 'name': name,
      };

      final response = await _dio.get('/character', queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return {'info': {'next': null}, 'results': []};
      }
      rethrow;
    }
  }
}