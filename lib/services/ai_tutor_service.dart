import 'dart:convert';
import 'package:http/http.dart' as http;

class AiTutorService {
  // 🚩 तुमची सुरक्षित API Key
  static const String _rawKey = 'AIzaSyBu4HnuaqB9jDch8Xx-E972skomfLl1ZBU';
  static String get _apiKey => _rawKey.trim();

  // १. उपलब्ध असलेले योग्य मॉडेल शोधणे
  static Future<String?> _getValidModel() async {
    try {
      final response = await http.get(
        Uri.parse('https://generativelanguage.googleapis.com/v1beta/models?key=$_apiKey'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List models = data['models'] ?? [];
        
        // प्रथम 'flash' मॉडेल शोधणे (हे सर्वात चांगले आहे)
        for (var m in models) {
          if (m['name'].toString().contains('flash') && m['supportedGenerationMethods'].contains('generateContent')) {
            return m['name']; // return something like 'models/gemini-1.5-flash'
          }
        }
        
        // जर फ्लॅश नाही सापडलं तर 'pro' शोधणे
        for (var m in models) {
          if (m['name'].toString().contains('pro') && m['supportedGenerationMethods'].contains('generateContent')) {
            return m['name'];
          }
        }
      }
    } catch (e) {
      print("Model discovery error: $e");
    }
    return null;
  }

  static Future<String> askAi(String question, List<dynamic> history, {String? imageBase64, String? mimeType}) async {
    try {
      // उपलब्ध मॉडेल शोधणे
      String? activeModel = await _getValidModel();
      
      // जर काहीच सापडले नाही, तर डिफॉल्ट मॉडेल वापरणे
      activeModel ??= "models/gemini-pro";

      final url = Uri.parse('https://generativelanguage.googleapis.com/v1beta/$activeModel:generateContent?key=$_apiKey');

      final List<Map<String, dynamic>> parts = [];
      parts.add({
        "text": "तुम्ही एक प्रोफेशनल टेक ट्यूटर आहात. युजरच्या भाषेत उत्तर द्या (मराठी/इंग्रजी). \nप्रश्न: $question"
      });

      // फोटो असल्यास जोडणे (फक्त फ्लॅश मॉडेलसाठी जास्त चांगले चालते)
      if (imageBase64 != null && mimeType != null && activeModel.contains('flash')) {
        parts.add({
          "inline_data": {
            "mime_type": mimeType,
            "data": imageBase64
          }
        });
      }

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [{"parts": parts}],
        }),
      ).timeout(const Duration(seconds: 25));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['candidates'] != null && data['candidates'].isNotEmpty) {
          return data['candidates'][0]['content']['parts'][0]['text'];
        }
        return "क्षमस्व, ए.आय. कडून प्रतिसाद मिळाला नाही.";
      } else {
        final errorData = jsonDecode(response.body);
        return "तांत्रिक अडचण: ${errorData['error']?['message'] ?? 'API Error'}";
      }
    } catch (e) {
      return "नेटवर्क एरर: इंटरनेट तपासा. ($e)";
    }
  }
}
