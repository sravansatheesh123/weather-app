import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../model_class/weathere_model.dart';

class WeatherService {
  final String apiKey = dotenv.env['OPENWEATHERMAP_API_KEY'] ?? "";

  Future<Weather> fetchWeatherByCity(String city) async {
    final uri = Uri.https(
      'api.openweathermap.org',
      '/data/2.5/weather',
      {'q': city, 'appid': apiKey, 'units': 'metric'},
    );

    final response = await http.get(uri);
    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load weather");
    }
  }

  Future<List<Forecast>> fetchForecastByCity(String city) async {
    final uri = Uri.https(
      'api.openweathermap.org',
      '/data/2.5/forecast',
      {'q': city, 'appid': apiKey, 'units': 'metric'},
    );

    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['list'];
      final dailyForecasts = list.where((item) => item['dt_txt'].contains('12:00:00')).toList();

      return dailyForecasts.map((json) => Forecast.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load forecast");
    }
  }
}
