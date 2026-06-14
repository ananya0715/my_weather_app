# 🌤️ Flutter Weather App

A beautiful weather app with:
- **Auto-detects your GPS location** (defaults to Kathmandu if denied)
- **Search any city** worldwide
- **5-day forecast** displayed as scrollable cards
- **Dynamic backgrounds** that change with weather conditions
- Remembers your last searched city

---

## 🚀 Setup Instructions

### 1. Add your API Key
Open `lib/services/weather_service.dart` and replace:
```dart
static const String _apiKey = 'YOUR_API_KEY_HERE';
```
with your OpenWeatherMap API key from the email you received.

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Run the app
```bash
flutter run
```

---

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── weather_model.dart             # Current weather data
│   └── forecast_model.dart            # 5-day forecast data
├── services/
│   ├── weather_service.dart           # OpenWeatherMap API calls
│   └── location_service.dart          # GPS detection
├── providers/
│   └── weather_provider.dart          # App state (Provider)
├── screens/
│   └── home_screen.dart               # Main screen UI
└── widgets/
    ├── search_bar.dart                # Search + location button
    ├── current_weather_card.dart      # Big weather display
    └── forecast_card.dart             # 5-day forecast cards
```

---

## 🔑 Key Functions

| Function | File | What it does |
|---|---|---|
| `getCurrentCityName()` | location_service.dart | GPS → city name |
| `getCurrentWeather(city)` | weather_service.dart | Fetch live weather |
| `get5DayForecast(city)` | weather_service.dart | Fetch 5-day data |
| `loadDefaultWeather()` | weather_provider.dart | Auto-load on start |
| `searchCity(city)` | weather_provider.dart | Search a city |
| `useCurrentLocation()` | weather_provider.dart | Re-detect GPS |

---

## ⚠️ Notes

- The free OpenWeatherMap plan provides **forecast** (next 5 days), not historical data.
- For real historical data, upgrade to One Call API 3.0 (free up to 1000 calls/day).
- API key activation takes ~2 hours after signup.
