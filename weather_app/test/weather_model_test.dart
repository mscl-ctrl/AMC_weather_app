import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model - fromJson', () {

    test('should return a valid Weather model from a realistic Manila API response', () {
      // 1. Arrange: Realistic Manila JSON response from OpenWeatherMap
      final Map<String, dynamic> jsonMap = {
        "coord": {"lon": 120.9822, "lat": 14.6042},
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "main": {
          "temp": 30.5,
          "feels_like": 35.2,
          "temp_min": 29.0,
          "temp_max": 32.0,
          "pressure": 1010,
          "humidity": 70
        },
        "visibility": 10000,
        "wind": {"speed": 4.12, "deg": 80},
        "clouds": {"all": 75},
        "dt": 1705051200,
        "sys": {
          "country": "PH",
          "sunrise": 1705011900,
          "sunset": 1705052400
        },
        "name": "Manila",
        "cod": 200
      };

      // 2. Act
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert
      expect(weather.city, 'Manila');
      expect(weather.temperature, 30.5);
      expect(weather.description, 'Clouds'); // Matches your model mapping
      expect(weather.mainCondition, 'Clouds');
      expect(weather.humidity, 70);
      expect(weather.windSpeed, 4.12);
    });

    test('should handle integer temperatures by converting them to doubles', () {
      // This test failed previously because 'wind' was missing.
      // Your model needs these keys to exist: 'weather', 'main', and 'wind'.
      final Map<String, dynamic> jsonMap = {
        "weather": [{"main": "Clear"}],
        "main": {
          "temp": 30, // Integer instead of double
          "humidity": 65
        },
        "wind": {"speed": 5}, // Integer instead of double
        "name": "Manila"
      };

      final weather = Weather.fromJson(jsonMap);

      // Assertions
      expect(weather.temperature, 30.0);
      expect(weather.windSpeed, 5.0);
      expect(weather.city, 'Manila');
    });

    test('should use default values when keys are missing (null safety)', () {
      // Testing the ?? operators in your factory
      final Map<String, dynamic> jsonMap = {
        "weather": [{}], // Empty weather object
        "main": {},      // Empty main object
        "wind": {},      // Empty wind object
        "name": null
      };

      final weather = Weather.fromJson(jsonMap);

      expect(weather.city, 'Unknown');
      expect(weather.temperature, 0.0);
      expect(weather.humidity, 0);
      expect(weather.windSpeed, 0.0);
    });
  });
}
