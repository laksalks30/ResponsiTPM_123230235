class MealSummary {
  MealSummary({
    required this.id,
    required this.name,
    required this.thumbUrl,
    required this.area,
  });

  final String id;
  final String name;
  final String thumbUrl;
  final String area;

  factory MealSummary.fromFilterJson(Map<String, dynamic> json) {
    return MealSummary(
      id: json['idMeal']?.toString() ?? '',
      name: json['strMeal']?.toString() ?? '',
      thumbUrl: json['strMealThumb']?.toString() ?? '',
      area: '-',
    );
  }

  MealSummary copyWith({String? area}) {
    return MealSummary(
      id: id,
      name: name,
      thumbUrl: thumbUrl,
      area: area ?? this.area,
    );
  }

  Map<String, dynamic> toFavoriteMap() {
    return {'id': id, 'name': name, 'thumbUrl': thumbUrl, 'area': area};
  }
}

class MealDetail {
  MealDetail({
    required this.id,
    required this.name,
    required this.thumbUrl,
    required this.category,
    required this.area,
    required this.instructions,
    required this.source,
  });

  final String id;
  final String name;
  final String thumbUrl;
  final String category;
  final String area;
  final String instructions;
  final String source;

  factory MealDetail.fromLookupJson(Map<String, dynamic> json) {
    return MealDetail(
      id: json['idMeal']?.toString() ?? '',
      name: json['strMeal']?.toString() ?? '',
      thumbUrl: json['strMealThumb']?.toString() ?? '',
      category: json['strCategory']?.toString() ?? '-',
      area: json['strArea']?.toString() ?? '-',
      instructions: json['strInstructions']?.toString() ?? '',
      source: json['strSource']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toFavoriteMap() {
    return {
      'id': id,
      'name': name,
      'thumbUrl': thumbUrl,
      'area': area,
      'category': category,
      'source': source,
    };
  }
}
