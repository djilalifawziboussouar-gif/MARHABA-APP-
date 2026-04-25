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
  static const String _apiKey =
      'sk-4c748a77afc643d3af13544ab5332644'; // TODO: Replace with actual key
  static const String _apiUrl = 'https://api.deepseek.com/v1/chat/completions';

  final List<Map<String, String>> _messages = [];

  void resetConversation() {
    _messages.clear();
  }

  Future<String> sendMessage(String userMessage, SiteTouristique site) async {
    if (_messages.isEmpty) {
      // First message, set up system prompt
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

    // Keep history tight (max 10 user/bot messages)
    if (_messages.length > 21) {
      // 1 system + 10 pairs (20 messages) -> max 21
      _messages.removeRange(1, 3);
    }

    try {
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'deepseek-chat',
          'messages': _messages,
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));
        String botReply = data['choices'][0]['message']['content'];
        _messages.add({'role': 'assistant', 'content': botReply});
        return botReply;
      } else {
        return "Sorry, I'm having trouble connecting right now. Can we try again later? (Error: ${response.statusCode})";
      }
    } catch (e) {
      return "Marhaba! As your guide, I seem to have lost my connection. Please check your internet and try asking me again.";
    }
  }
}
