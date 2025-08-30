import 'package:dio/dio.dart';
import '../models/qourt.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://dummyjson.com'),
  );

  // Fetch Quotes
  Future<List<Qourt>> fetchQuotes() async {
    final response = await _dio.get('/quotes');
    final data = response.data['quotes'] as List; // API returns {quotes: []}
    return data
        .map((e) => Qourt.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
