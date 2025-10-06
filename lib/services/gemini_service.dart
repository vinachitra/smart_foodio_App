import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:smart_foodio_app/env/env.dart';
import 'package:smart_foodio_app/model/nutrition.dart';

class GeminiService {
  late final GenerativeModel model;

  GeminiService() {
    final apiKey = Env.geminiApiKey;
    final modelGenerationConfig = GenerationConfig(
      temperature: 0,
      responseMimeType: 'application/json',
      responseSchema: Schema(
        SchemaType.object,
        requiredProperties: ["nutrition"],
        properties: {
         "nutrition": Schema(
           SchemaType.object,
           requiredProperties: ["calories", "carbs", "protein", "fat", "fiber"],
           properties: {
             "calories": Schema(SchemaType.integer),
             "carbs": Schema(SchemaType.integer),
             "protein": Schema(SchemaType.integer),
             "fat": Schema(SchemaType.integer),
             "fiber": Schema(SchemaType.integer),
           },
         ),
        },
      ),
    );

    model = GenerativeModel(
      model: 'gemini-2.0-flash',
      apiKey: apiKey,
      generationConfig: modelGenerationConfig,
      systemInstruction: Content.system(
        "I am a nutrition analysis engine. "
            "Given a food name, output its estimated nutrition values. "
            "Indicators: calories, carbs, protein, fat, fiber. "
            "All values are in grams (except calories in kcal). "
            "Return only JSON following the schema.",
      ),
    );
  }

  Future<Nutrition?> getNutrition(String foodName) async {
    final prompt = "The name of the food is $foodName.";
    final content = [Content.text(prompt)];
    final response = await model.generateContent(content);

    if (response.text == null) return null;

    try {
      final Map<String, dynamic> json = jsonDecode(response.text!);

      return Nutrition.fromJson(json['nutrition']);
    } catch (_) {
      return null;
    }
  }
}