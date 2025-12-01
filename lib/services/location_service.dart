import 'package:geolocator/geolocator.dart';

class LocationService {
  static Future<Position> getCurrent() async {
    bool enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) {
      throw Exception('Location services disabled');
    }
    LocationPermission p = await Geolocator.checkPermission();
    if (p == LocationPermission.denied) {
      p = await Geolocator.requestPermission();
      if (p == LocationPermission.denied) {
        throw Exception('Location permission denied');
      }
    }
    if (p == LocationPermission.deniedForever) {
      throw Exception('Location permission permanently denied');
    }
    return Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.best);
  }
}
