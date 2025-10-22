import 'package:google_generative_ai/google_generative_ai.dart';

class ChatModel {
  final String apiKey;

  ChatModel({required this.apiKey});

  Future<String> sendMessage(String message) async {
    try {
      final model = GenerativeModel(model: "gemini-2.0-flash", apiKey: apiKey);

      final content = [
        Content.text(
            "You are a friendly pet health assistant. Help pet owners understand symptoms safely.\nUser: $message"),
      ];

      final response = await model.generateContent(content);
      return response.text ??
          "Sorry, I couldn’t understand that. Could you try rephrasing?";
    } catch (e) {
      return "⚠️ Something went wrong: $e";
    }
  }
}
