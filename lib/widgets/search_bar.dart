import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class WeatherSearchBar extends StatefulWidget {
  const WeatherSearchBar({super.key});

  @override
  State<WeatherSearchBar> createState() => _WeatherSearchBarState();
}

class _WeatherSearchBarState extends State<WeatherSearchBar> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _search(BuildContext context) {
    final query = _controller.text.trim();
    if (query.isEmpty) return;
    context.read<WeatherProvider>().searchCity(query);
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(25),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.black.withAlpha(50)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.my_location, color: Color(0xFF1A1A1A)),
            tooltip: 'Use my location',
            onPressed: () {
              _controller.clear();
              context.read<WeatherProvider>().useCurrentLocation();
            },
          ),
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              style: const TextStyle(color: Color(0xFF1A1A1A), fontSize: 16),
              textInputAction: TextInputAction.search,
              decoration: const InputDecoration(
                hintText: 'Search city...',
                hintStyle: TextStyle(color: Color(0xFF666666)),
                border: InputBorder.none,
                isDense: true,
              ),
              onSubmitted: (_) => _search(context),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF1A1A1A)),
            onPressed: () => _search(context),
          ),
        ],
      ),
    );
  }
}
