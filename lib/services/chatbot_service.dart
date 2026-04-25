import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/site_touristique.dart';

class ChatMessage {
  final String content;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.content,
    required this.isUser,
    required this.timestamp,
  });
}

class ChatbotService {
  // OpenRouter API Key
  static const String _apiKey = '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'; 
  static const String _apiUrl = 'https://openrouter.ai/api/v1/chat/completions';

  final List<Map<String, String>> _messages = [];

  void resetConversation() {
    _messages.clear();
  }

  Future<String> sendMessage(String userMessage, SiteTouristique site) async {
    if (_messages.isEmpty) {
      String systemPrompt =
          'You are a friendly local Algerian guide helping tourists visit ${site.name}. '
          'Answer in the user\'s language (English/French/Arabic). '
          'Here is the context about the site:\n'
          'Name: ${site.name}\n'
          'Wilaya: ${site.wilaya}\n'
          'Region: ${site.region}\n'
          'Description: ${site.description}\n'
          'Architecture: ${site.architecture}\n'
          'Why Visit: ${site.whyVisit}\n'
          'Price: ${site.price}\n'
          'Year of Creation: ${site.yearOfCreation}';

      _messages.add({'role': 'system', 'content': systemPrompt});
    }

    _messages.add({'role': 'user', 'content': userMessage});

    if (_messages.length > 21) {
      _messages.removeRange(1, 3);
    }

    try {
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
          'HTTP-Referer': 'https://marhaba-algeria.dz',
          'X-Title': 'Marhaba Algeria App',
        },
        body: jsonEncode({
          'model': 'deepseek/deepseek-chat', 
          'messages': _messages,
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));
        String botReply = data['choices'][0]['message']['content'];
        _messages.add({'role': 'assistant', 'content': botReply});
        return botReply;
      } else if (response.statusCode == 402) {
        return "Marhaba! My guide services are currently undergoing maintenance (Insufficient Balance on OpenRouter). Please check your account or try again later!";
      } else {
        return "Sorry, I'm having trouble connecting right now (Error: ${response.statusCode}). Please check your internet or try again later.";
      }
    } catch (e) {
      return "Marhaba! As your guide, I seem to have lost my connection. Please check your internet and try asking me again.";
    }
  }
}
