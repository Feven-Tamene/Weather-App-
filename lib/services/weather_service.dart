import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "caf41572d2cc072d1cc867ab5e0d078f";

  Future<Map<String, dynamic>?> getWeather(String city) async {
    try {
      final url =
          "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric";

      final res = await http.get(Uri.parse(url));
      final data = jsonDecode(res.body);

      // safe check (string OR int)
      if (data["cod"].toString() != "200") {
        return null;
      }

      return data;
    } catch (e) {
      return null;
    }
  }
}
//caf41572d2cc072d1cc867ab5e0d078f