import 'dart:convert';
import 'package:http/http.dart' as http;

/// Talks to a free, keyless LLM API (Pollinations.ai).
/// It uses the OpenAI chat-completions format, so switching to a paid
/// provider later only means changing the URL and adding an
/// `Authorization: Bearer <key>` header (key passed with --dart-define).
class AiService {
  // Keyless when called from a native app (Android/iOS/Windows).
  // In Chrome it returns 403: browser requests need a captcha token.
  static const _endpoint = 'https://text.pollinations.ai/openai';

  Future<String> ask(String prompt) async {
    final response = await http
        .post(
          Uri.parse(_endpoint),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'model': 'openai',
            'messages': [
              {'role': 'user', 'content': prompt},
            ],
          }),
        )
        .timeout(const Duration(seconds: 60));

    if (response.statusCode != 200) {
      throw Exception('AI request failed (${response.statusCode})');
    }

    // Path to the answer: choices[0].message.content
    final data = jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final choices = data['choices'] as List<dynamic>;
    final message = (choices.first as Map<String, dynamic>)['message'];
    return (message as Map<String, dynamic>)['content'] as String;
  }
}
