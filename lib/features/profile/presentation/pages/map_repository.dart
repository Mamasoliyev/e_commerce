import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as loc;
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:shared_preferences/shared_preferences.dart';

class MapRepository {
  final loc.Location _location = loc.Location();

  MapRepository() {
    _location.changeSettings(
      accuracy: loc.LocationAccuracy.high,
      interval: 1000,
      distanceFilter: 1,
    );
  }

  Future<LatLng> getCurrentLocation() async {
    bool serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) {
        throw Exception('Location service disabled');
      }
    }

    loc.PermissionStatus permissionGranted = await _location.hasPermission();
    if (permissionGranted == loc.PermissionStatus.denied) {
      permissionGranted = await _location.requestPermission();
      if (permissionGranted != loc.PermissionStatus.granted &&
          permissionGranted != loc.PermissionStatus.grantedLimited) {
        throw Exception('Location permission denied');
      }
    }

    if (permissionGranted == loc.PermissionStatus.deniedForever) {
      throw Exception(
        'Location permission permanently denied. Iltimos, qurilma sozlamalaridan ruxsat bering.',
      );
    }

    final loc.LocationData locData = await _location.getLocation();
    if (locData.latitude == null || locData.longitude == null) {
      throw Exception('Joylashuv aniqlanmadi');
    }
    return LatLng(locData.latitude!, locData.longitude!);
  }

  Future<List<LatLng>> searchAddress(String query) async {
    if (query.trim().isEmpty) return [];
    final results = await geocoding.locationFromAddress(query);
    return results.map((r) => LatLng(r.latitude, r.longitude)).toList();
  }

  Future<List<geocoding.Placemark>> getPlaceFromCoordinates(LatLng pos) async {
    return await geocoding.placemarkFromCoordinates(
      pos.latitude,
      pos.longitude,
    );
  }

  static const String _kSearchHistoryKey = 'search_history';

  Future<void> saveSearchHistory(List<String> history) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kSearchHistoryKey, history);
  }

  Future<List<String>> loadSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_kSearchHistoryKey) ?? [];
  }

  Future<void> clearSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kSearchHistoryKey);
  }
}
