import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import '../services/weather_service.dart';
import '../services/location_service.dart';
import 'package:flutter/material.dart';

enum WeatherStatus { initial, loading, success, error }

class WeatherProvider extends ChangeNotifier {
  WeatherModel? currentWeather;
  List<DailyForecast> forecasts = [];
  WeatherStatus status = WeatherStatus.initial;
  String errorMessage = '';
  String currentCity = 'Damak';

  final WeatherService _weatherService = WeatherService();
  final LocationService _locationService = LocationService();

  Future<void> loadDefaultWeather() async {
    status = WeatherStatus.loading;
    notifyListeners();
    await _fetchWeather('Damak');
  }

  Future<void> searchCity(String cityName) async {
    if (cityName.trim().isEmpty) return;
    status = WeatherStatus.loading;
    errorMessage = '';
    notifyListeners();
    await _fetchWeather(cityName.trim());
  }

  Future<void> useCurrentLocation() async {
    status = WeatherStatus.loading;
    errorMessage = '';
    notifyListeners();
    try {
      final city = await _locationService.getCurrentCityName();
      await _fetchWeather(city);
    } catch (e) {
      errorMessage = 'Could not detect location.';
      status = WeatherStatus.error;
      notifyListeners();
    }
  }

  Future<void> _fetchWeather(String cityName) async {
    try {
      final results = await Future.wait([
        _weatherService.getCurrentWeather(cityName),
        _weatherService.get5DayForecast(cityName),
      ]);
      currentWeather = results[0] as WeatherModel;
      forecasts = results[1] as List<DailyForecast>;
      currentCity = cityName;
      status = WeatherStatus.success;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
      status = WeatherStatus.error;
    }
    notifyListeners();
  }

  List<Color> get backgroundGradient {
    if (currentWeather == null) {
      return [const Color(0xFFD0D0D0), const Color(0xFF888888)];
    }
    return [
      _weatherService.getStartColor(currentWeather!.condition),
      _weatherService.getEndColor(currentWeather!.condition),
    ];
  }

  String getIconUrl(String iconCode) {
    return _weatherService.getIconUrl(iconCode);
  }
}
