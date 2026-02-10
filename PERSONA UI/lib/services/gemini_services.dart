import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  static const String apiKey = "";

  static Future<String> sendMessage(String message) async {
    final url = Uri.parse(
      "https://generativelanguage.googleapis.com/v1/models/Gemini 2.5 Flash:generateContent?key=$apiKey",
    );

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {
                "text":
                "You are a legal counsel assistant in the Philippines. Answer clearly.\n\n$message"
              }
            ]
          }
        ]
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data["candidates"][0]["content"]["parts"][0]["text"];
    } else {
      return "ERROR ${response.statusCode}: ${data["error"]["message"]}";
    }
  }
}
