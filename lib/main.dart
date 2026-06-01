import 'package:flutter/material.dart';
import 'ollama_service.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ChatScreen(),
    );
  }
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final ollama = OllamaService();

  String response = '';

  void sendPrompt() async {
    final result = await ollama.generateResponse(controller.text);

    setState(() {
      response = result;
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ollama Flutter'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'Ask something...',
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: sendPrompt,
              child: Text('Send'),
            ),
            SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Text(response),
              ),
            )
          ],
        ),
      ),
    );
  }
}