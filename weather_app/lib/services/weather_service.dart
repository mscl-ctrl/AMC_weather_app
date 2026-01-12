import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  //Static Constant -
  static const String apiKey = '5f07e97512310115f05679e0750a4eba';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async{
    try {
      String url = '$baseUrl?q=$cityName&appid=$apiKey&unit=metric';

      if (kIsWeb) {
        url = 'https://corsproxy.io/?${Uri.encodeComponent(url)}';
      }

      final http.Response response = await http.get(Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Weather.fromJson(data);
      }
      else if (response.statusCode == 404) {
        throw Exception('City not found. pls check the spelling');
      }
      else {
        throw Exception('Failed to load weather. Status: ${response.statusCode}');
      }
    }
    catch (e) {
      throw Exception('Failed to load weather: $e');
    }
  }

}