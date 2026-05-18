import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/meal_models.dart';

class MealApi {
  static const String _host = 'www.themealdb.com';
  static const String _basePath = '/api/json/v1/1';

  static Future<List<MealSummary>> fetchMealsByCategory(String category) async {
    final uri = Uri.https(_host, '$_basePath/filter.php', {'c': category});
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final list = (decoded['meals'] as List?) ?? [];
    final summaries = list
        .map((item) => MealSummary.fromFilterJson(item as Map<String, dynamic>))
        .where((meal) => meal.id.isNotEmpty)
        .toList();

    final enriched = await Future.wait(
      summaries.map((meal) async {
        final detail = await fetchMealDetail(meal.id);
        if (detail == null) {
          return meal;
        }
        return meal.copyWith(area: detail.area);
      }),
    );

    return enriched;
  }

  static Future<MealDetail?> fetchMealDetail(String id) async {
    final uri = Uri.https(_host, '$_basePath/lookup.php', {'i': id});
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      return null;
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final list = (decoded['meals'] as List?) ?? [];
    if (list.isEmpty) {
      return null;
    }

    return MealDetail.fromLookupJson(list.first as Map<String, dynamic>);
  }
}
