import 'dart:convert';
import 'package:http/http.dart' as http;

class AiMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  AiMessage({required this.text, required this.isUser, DateTime? timestamp})
      : timestamp = timestamp ?? DateTime.now();
  
  Map<String, String> toBackend() => {
    'role': isUser ? 'user' : 'model',
    'text': text,
  };
}

class AiService {
  static const String baseUrl = 'http://10.0.2.2:3000';

  static Future<String?> sendMessage(String message, List<AiMessage> history) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/ai-chat'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'message': message,
          'history': history.map((m) => m.toBackend()).toList(),
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['reply'];
      }
      return null;
    } catch (e) {
      print('AI Service Error: $e');
      return null;
    }
  }
}
