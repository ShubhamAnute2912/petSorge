import 'package:flutter/material.dart';
import 'package:superx/Controller/chatHealthAssistant_controller.dart';
import '../Model/chatHealthAssistant_model.dart';

class PetChatScreen extends StatefulWidget {
  const PetChatScreen({super.key});

  @override
  State<PetChatScreen> createState() => _PetChatScreenState();
}

class _PetChatScreenState extends State<PetChatScreen> {
  late final ChatController _controller;
  final TextEditingController _textController = TextEditingController();

  // Custom color palette
  static const Color primaryColor = Color.fromARGB(255, 213, 167, 117);
  static const Color secondaryColor = Color(0xFFDAB49D);
  static const Color backgroundColor = Color(0xFFFFF8F0);
  static const Color textColor = Color(0xFF3A3A3A);

  @override
  void initState() {
    super.initState();
    final chatModel = ChatModel(apiKey: "AIzaSyAjuM9UnIoshWxKEgu9LKG4QP7KVlYpwrM"); // Replace with your API key
    _controller = ChatController(model: chatModel);
  }

  void _sendMessage() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    _textController.clear();
    setState(() {
      _controller.messages.add({"role": "user", "text": text});
      _controller.isLoading = true;
    });

    final response = await _controller.model.sendMessage(text);

    setState(() {
      _controller.messages.add({"role": "bot", "text": response});
      _controller.isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text("Pet Health Assistant"),
        backgroundColor: backgroundColor,
        elevation: 4,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _controller.messages.length,
              itemBuilder: (context, index) {
                final msg = _controller.messages[index];
                final isBot = msg['role'] == 'bot';
                return Align(
                  alignment:
                      isBot ? Alignment.centerLeft : Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(14),
                    constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.75),
                    decoration: BoxDecoration(
                      gradient: isBot
                          ? LinearGradient(
                              colors: [primaryColor, secondaryColor],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : null,
                      color: isBot ? null : Colors.grey[200],
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: Radius.circular(isBot ? 0 : 16),
                        bottomRight: Radius.circular(isBot ? 16 : 0),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          offset: const Offset(0, 2),
                          blurRadius: 4,
                        )
                      ],
                    ),
                    child: Text(
                      msg['text']!,
                      style: TextStyle(
                          color: isBot ? Colors.white : textColor,
                          fontSize: 16),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_controller.isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(color: primaryColor),
            ),
          const Divider(height: 1, color: Colors.grey),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            color: backgroundColor,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: TextField(
                      controller: _textController,
                      decoration: const InputDecoration(
                        hintText: "Ask about your pet...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    color: primaryColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
