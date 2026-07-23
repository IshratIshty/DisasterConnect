import 'dart:convert';
import 'package:http/http.dart' as http;
class ApiService {

  static const String liveApiUrl = 'https://real-disaster-api.com/v1/alerts';


  static Future<List<Map<String, dynamic>>> fetchRealTimeAlerts() async {
    try {
      final response = await http.get(
        Uri.parse(liveApiUrl),
        headers: {
          'Content-Type': 'application/json',

        },
      );

      if (response.statusCode == 200) {

        final decodedData = json.decode(response.body);


        List<dynamic> rawList = decodedData['alerts'] ?? [];

        List<Map<String, dynamic>> alertsList = rawList.map((item) {
          return {
            'title': item['title'] ?? 'জরুরি সতর্কতা',
            'region': item['region'] ?? 'বাংলাদেশ',
            'signal': item['signal'] ?? 'সংকেত প্রযোজ্য নয়',
            'time': item['time'] ?? 'এই মাত্র',
            'severity': item['severity'] ?? 'medium',
          };
        }).toList();

        return alertsList;
      } else {
        throw 'সার্ভার থেকে লাইভ ডেটা আনতে ব্যর্থ হয়েছে (কোড: \${response.statusCode})';
      }
    } catch (e) {
      print('রিয়েল-টাইম ডেটা আনতে ত্রুটি ঘটেছে: \$e');
      return [];
    }
  }
}