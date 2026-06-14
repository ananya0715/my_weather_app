import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../models/weather_model.dart';

class CurrentWeatherCard extends StatelessWidget {
  final WeatherModel weather;
  final String iconUrl;

  const CurrentWeatherCard({
    super.key,
    required this.weather,
    required this.iconUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        children: [
          // City + Date
          Text(
            '${weather.city}, ${weather.country}',
            style: const TextStyle(
              color: Color(0xFF1A1A1A),
              fontSize: 28,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            DateFormat('EEEE, MMM d • h:mm a').format(weather.dateTime),
            style: const TextStyle(
              color: Color(0xFF3A3A3A),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 16),

          // Icon + Temperature
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CachedNetworkImage(
                imageUrl: iconUrl,
                width: 100,
                height: 100,
                placeholder: (ctx, url) =>
                    const SizedBox(width: 100, height: 100),
                errorWidget: (ctx, url, err) =>
                    const Icon(Icons.cloud, size: 80, color: Color(0xFF333333)),
              ),
              const SizedBox(width: 8),
              Text(
                '${weather.temperature.round()}°',
                style: const TextStyle(
                  color: Color(0xFF1A1A1A),
                  fontSize: 80,
                  fontWeight: FontWeight.w200,
                  height: 1,
                ),
              ),
            ],
          ),

          // Condition
          Text(
            _capitalize(weather.description),
            style: const TextStyle(
              color: Color(0xFF1A1A1A),
              fontSize: 20,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Feels like ${weather.feelsLike.round()}°C',
            style: const TextStyle(
              color: Color(0xFF3A3A3A),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 24),

          // Stats row
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.black.withAlpha(20),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.black.withAlpha(40)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(
                  icon: Icons.water_drop_outlined,
                  label: 'Humidity',
                  value: '${weather.humidity}%',
                ),
                _Divider(),
                _StatItem(
                  icon: Icons.air,
                  label: 'Wind',
                  value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
                ),
                _Divider(),
                _StatItem(
                  icon: Icons.speed_outlined,
                  label: 'Pressure',
                  value: '${weather.pressure} hPa',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _capitalize(String s) {
    if (s.isEmpty) return s;
    return s[0].toUpperCase() + s.substring(1);
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF1A1A1A), size: 22),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF1A1A1A),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF3A3A3A),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 1,
      color: Colors.black26,
    );
  }
}
