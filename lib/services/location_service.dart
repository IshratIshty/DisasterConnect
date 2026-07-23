import 'package:geolocator/geolocator.dart';

class LocationService {

  static Future<Position> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('লোকেশন সার্ভিস বন্ধ করা আছে। দয়া করে চালু করুন।');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('লোকেশন পার্মিশন দেওয়া হয়নি।');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('লোকেশন পার্মিশন স্থায়ীভাবে বন্ধ করা আছে। সেটিংস থেকে অনুমতি দিন।');
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}