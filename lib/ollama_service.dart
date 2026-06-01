import 'dart:convert';
import 'package:http/http.dart' as http;

class OllamaService {
  Future<String> generateResponse(String prompt) async {
    final response = await http.post(
      Uri.parse('http://10.0.2.2:11434/api/generate'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "model": "llama3",
        "prompt": prompt,
        "stream": false
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['response'];
    } else {
      throw Exception('Failed to connect to Ollama');
    }
  }
}