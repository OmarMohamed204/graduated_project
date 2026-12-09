import 'package:geolocator/geolocator.dart';

class LocationService {
  // Get current location
  Future<Position> getCurrentLocation() async {

    // 1. Check if GPS is enabled
    bool serviceEnabled =
        await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception('Location service is disabled');
    }

    // 2. Check permission
    LocationPermission permission =
        await Geolocator.checkPermission();

    // 3. Request permission if denied
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    // 4. Check permission again
    if (permission == LocationPermission.denied) {
      throw Exception('Location permission denied');
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permission permanently denied');
    }

    // 5. Get current position
    Position position =
        await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );

    return position;
  }
}