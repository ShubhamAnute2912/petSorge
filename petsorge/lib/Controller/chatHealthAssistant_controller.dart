import 'package:superx/Model/chatHealthAssistant_model.dart';



class ChatController {
  final ChatModel model;

  ChatController({required this.model});

  final List<Map<String, String>> messages = []; // {"role": "user"/"bot", "text": "message"}
  bool isLoading = false;

  Future<void> sendMessage(String text) async {
    if (text.isEmpty) return;

    messages.add({"role": "user", "text": text});
    isLoading = true;

    final response = await model.sendMessage(text);

    messages.add({"role": "bot", "text": response});
    isLoading = false;
  }
}
