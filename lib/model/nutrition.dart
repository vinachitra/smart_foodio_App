class Nutrition {
  final int calories;
  final int carbs;
  final int protein;
  final int fat;
  final int fiber;

  Nutrition({
    required this.calories,
    required this.carbs,
    required this.protein,
    required this.fat,
    required this.fiber,
  });

  factory Nutrition.fromJson(Map<String, dynamic> json) {
    int parse(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      return int.tryParse(value.toString()) ?? 0;
    }

    return Nutrition(
      calories: parse(json['calories']),
      carbs: parse(json['carbs']),
      protein: parse(json['protein']),
      fat: parse(json['fat']),
      fiber: parse(json['fiber']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'calories': calories,
      'carbs': carbs,
      'protein': protein,
      'fat': fat,
      'fiber': fiber,
    };
  }

  String get formattedNutrition {
    return 'Calories: $calories kkal\nCarbs: $carbs g\nProtein: $protein g\nFat: $fat g\nFiber: $fiber g';
  }

  @override
  String toString() {
    return 'Nutrition(calories: $calories, carbs: $carbs, protein: $protein, fat: $fat, fiber: $fiber)';
  }
}