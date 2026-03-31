import 'package:dio/dio.dart';

class ApiService {
  static final Dio _dio = Dio();

  static Future<List<String>> getCategories() async {
    final response =
        await _dio.get('https://dummyjson.com/products/categories');
    return List<String>.from(response.data);
  }

  static Future<List<dynamic>> getProducts(String apiUrl) async {
    final response = await _dio.get(apiUrl);
    return response.data['products'];
  }
}
