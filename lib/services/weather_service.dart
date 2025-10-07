import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  static const String _baseUrl = 'https://api.open-meteo.com/v1/forecast';

  Future<Weather> getCurrentWeather(double latitude, double longitude) async {
    try {
      final url = Uri.parse(
        '$_baseUrl?latitude=$latitude&longitude=$longitude&current=temperature_2m,weather_code&daily=temperature_2m_max,temperature_2m_min&timezone=auto',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final cityName = await _getCityName(latitude, longitude);
        return Weather.fromJson(data, cityName);
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (e) {
      throw Exception('Error fetching weather: $e');
    }
  }

  Future<String> _getCityName(double latitude, double longitude) async {
    try {
      // Using OpenStreetMap Nominatim API for reverse geocoding
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=$latitude&lon=$longitude&zoom=10&addressdetails=1',
      );

      final response = await http.get(
        url,
        headers: {'User-Agent': 'WeatherlyApp/1.0'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final address = data['address'];
        
        // Try to get city name from different fields
        String cityName = address['city'] ?? 
                         address['town'] ?? 
                         address['village'] ?? 
                         address['municipality'] ?? 
                         address['county'] ?? 
                         'Unknown Location';
        
        return cityName;
      } else {
        return 'Unknown Location';
      }
    } catch (e) {
      return 'Unknown Location';
    }
  }
}
