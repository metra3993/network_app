import 'package:dio/dio.dart';

import 'models/joke.dart';
import 'models/quote.dart';
import 'models/fact.dart';

class ApiNinjasApi {
  final Dio _dio;
  ApiNinjasApi(this._dio);

  // Jokes: без limit
  Future<List<Joke>> getJokes() async {
    final resp = await _dio.get('/v1/jokes');
    final data = resp.data;
    if (data is List) {
      return data.map((e) => Joke.fromJson(Map<String, dynamic>.from(e))).toList();
    }
    return [];
  }

  // Facts: обычно бесплатный, без параметров
  Future<List<Fact>> getFacts() async {
    final resp = await _dio.get('/v1/facts');
    final data = resp.data;
    if (data is List) {
      return data.map((e) => Fact.fromJson(Map<String, dynamic>.from(e))).toList();
    }
    return [];
  }

  // Оставим quotes, но НЕ вызываем, если у тебя премиум.
  Future<List<Quote>> getQuotes() async {
    final resp = await _dio.get('/v1/quotes');
    final data = resp.data;
    if (data is List) {
      return data.map((e) => Quote.fromJson(Map<String, dynamic>.from(e))).toList();
    }
    return [];
  }
}
