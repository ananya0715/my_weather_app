import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  /// Requests permission and returns the user's current city name.
  /// Falls back to 'damak' if permission denied or GPS fails.
  Future<String> getCurrentCityName() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return 'Damak';

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return 'Damak';
      }

      if (permission == LocationPermission.deniedForever) return 'Damak';

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 10),
        ),
      );
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        return placemarks[0].locality ??
            placemarks[0].administrativeArea ??
            'Damak';
      }
    } catch (e) {
      // If anything fails, fall back to Damak
    }
    return 'Damak';
  }
}
