import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';

class WeatherService {
  static final String _apiKey =
      dotenv.env['OPENWEATHER_API_KEY'] ?? '21a1beddcd6e3a027ef8ee129fe22fb9';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  /// Fetches current weather for a given city name.
  Future<WeatherModel> getCurrentWeather(String cityName) async {
    final url =
        '$_baseUrl/weather?q=${Uri.encodeComponent(cityName)}&appid=$_apiKey&units=metric';

    final response =
        await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 401) {
      throw Exception(
          'Invalid API key. Please check your OpenWeatherMap API key.');
    } else if (response.statusCode == 404) {
      throw Exception('City "$cityName" not found. Please check the spelling.');
    } else {
      throw Exception('Failed to load weather. Status: ${response.statusCode}');
    }
  }

  /// Fetches 5-day forecast (3-hour intervals) for a city.
  Future<List<DailyForecast>> get5DayForecast(String cityName) async {
    final url =
        '$_baseUrl/forecast?q=${Uri.encodeComponent(cityName)}&appid=$_apiKey&units=metric&cnt=40';

    final response =
        await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List<dynamic> list = data['list'];

      Map<String, DailyForecast> dailyMap = {};

      for (var item in list) {
        final date = DateTime.fromMillisecondsSinceEpoch(
          (item['dt'] as int) * 1000,
        );
        final dateKey = '${date.year}-${date.month}-${date.day}';

        if (!dailyMap.containsKey(dateKey) || date.hour == 12) {
          dailyMap[dateKey] = DailyForecast.fromJson(item);
        }
      }

      return dailyMap.values.take(5).toList();
    } else if (response.statusCode == 401) {
      throw Exception(
          'Invalid API key. Please check your OpenWeatherMap API key.');
    } else {
      throw Exception(
          'Failed to load forecast. Status: ${response.statusCode}');
    }
  }

  /// Returns the full icon URL for a given OpenWeatherMap icon code.
  String getIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@2x.png';
  }

  /// Start color of gradient — greyish tones.
  Color getStartColor(String condition) => const Color(0xFFD0D0D0);

  /// End color of gradient — darker grey.
  Color getEndColor(String condition) => const Color(0xFF888888);
}
