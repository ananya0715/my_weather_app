import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../models/forecast_model.dart';

class ForecastCard extends StatelessWidget {
  final DailyForecast forecast;
  final String iconUrl;
  final bool isFirst;

  const ForecastCard({
    super.key,
    required this.forecast,
    required this.iconUrl,
    this.isFirst = false,
  });

  @override
  Widget build(BuildContext context) {
    final isToday = _isToday(forecast.date);

    return Container(
      width: 90,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: isToday
            ? Colors.black.withAlpha(40)
            : Colors.black.withAlpha(15),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isToday
              ? Colors.black.withAlpha(80)
              : Colors.black.withAlpha(30),
          width: isToday ? 1.5 : 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isToday ? 'Today' : DateFormat('EEE').format(forecast.date),
            style: TextStyle(
              color: const Color(0xFF1A1A1A),
              fontSize: 13,
              fontWeight: isToday ? FontWeight.w700 : FontWeight.w600,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            DateFormat('MMM d').format(forecast.date),
            style: const TextStyle(
              color: Color(0xFF3A3A3A),
              fontSize: 10,
            ),
          ),

          const SizedBox(height: 8),

          CachedNetworkImage(
            imageUrl: iconUrl,
            width: 48,
            height: 48,
            placeholder: (ctx, url) => const SizedBox(width: 48, height: 48),
            errorWidget: (ctx, url, err) =>
                const Icon(Icons.cloud, color: Color(0xFF555555), size: 40),
          ),

          const SizedBox(height: 6),

          Text(
            forecast.condition,
            style: const TextStyle(color: Color(0xFF3A3A3A), fontSize: 10),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 8),

          Text(
            '${forecast.tempMax.round()}°',
            style: const TextStyle(
              color: Color(0xFF1A1A1A),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),

          Text(
            '${forecast.tempMin.round()}°',
            style: const TextStyle(
              color: Color(0xFF555555),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}
