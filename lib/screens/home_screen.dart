import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../providers/weather_provider.dart';
import '../widgets/search_bar.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/forecast_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, provider, _) {
        final gradient = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: provider.backgroundGradient,
        );
        return Scaffold(
          body: AnimatedContainer(
            duration: const Duration(milliseconds: 800),
            decoration: BoxDecoration(gradient: gradient),
            child: SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  const WeatherSearchBar(),
                  const SizedBox(height: 8),
                  Expanded(
                    child: _buildBody(context, provider),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, WeatherProvider provider) {
    switch (provider.status) {
      case WeatherStatus.initial:
      case WeatherStatus.loading:
        return const Center(
          child: SpinKitFadingCircle(color: Color(0xFF1A1A1A), size: 60),
        );

      case WeatherStatus.error:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.cloud_off, color: Color(0xFF333333), size: 64),
                const SizedBox(height: 16),
                Text(
                  provider.errorMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF1A1A1A), fontSize: 16),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black.withAlpha(40),
                    foregroundColor: const Color(0xFF1A1A1A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try Again'),
                  onPressed: () => provider.loadDefaultWeather(),
                ),
              ],
            ),
          ),
        );

      case WeatherStatus.success:
        return _buildWeatherContent(context, provider);
    }
  }

  Widget _buildWeatherContent(BuildContext context, WeatherProvider provider) {
    final weather = provider.currentWeather!;
    final forecasts = provider.forecasts;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),

          CurrentWeatherCard(
            weather: weather,
            iconUrl: provider.getIconUrl(weather.iconCode),
          ),

          const SizedBox(height: 24),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: const [
                Icon(Icons.calendar_today, color: Color(0xFF3A3A3A), size: 16),
                SizedBox(width: 8),
                Text(
                  '5-DAY FORECAST',
                  style: TextStyle(
                    color: Color(0xFF3A3A3A),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          if (forecasts.isNotEmpty)
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                physics: const BouncingScrollPhysics(),
                itemCount: forecasts.length,
                itemBuilder: (context, index) {
                  final forecast = forecasts[index];
                  return ForecastCard(
                    forecast: forecast,
                    iconUrl: provider.getIconUrl(forecast.iconCode),
                    isFirst: index == 0,
                  );
                },
              ),
            ),

          const SizedBox(height: 24),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withAlpha(20),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black.withAlpha(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'MORE DETAILS',
                    style: TextStyle(
                      color: Color(0xFF3A3A3A),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _DetailRow(
                          icon: Icons.visibility_outlined,
                          label: 'Visibility',
                          value:
                              '${(weather.visibility / 1000).toStringAsFixed(1)} km',
                        ),
                      ),
                      Expanded(
                        child: _DetailRow(
                          icon: Icons.thermostat_outlined,
                          label: 'Feels Like',
                          value: '${weather.feelsLike.round()}°C',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF3A3A3A), size: 18),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF555555),
                fontSize: 11,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                color: Color(0xFF1A1A1A),
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
