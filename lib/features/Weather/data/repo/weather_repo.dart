import 'package:dio/dio.dart';

import '../model/weather_model.dart';


class WeatherRepo {
  final Dio dio = Dio();
  final String apiKey = '836086f05b344448a16dd41ee51c6320';
  final String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<WeatherModel?> getWeather(String city) async {
    try {
      var response = await dio.get(baseUrl, queryParameters: {
        'q': city,
        'units': 'metric',
        'appid': apiKey,
      });
      return WeatherModel.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }

  Future<WeatherModel?> getWeatherByCoords(double lat, double lon) async {
    try {
      var response = await dio.get(baseUrl, queryParameters: {
        'lat': lat,
        'lon': lon,
        'units': 'metric',
        'appid': apiKey,
      });
      return WeatherModel.fromJson(response.data);
    } catch (e) {
      print("Error fetching weather by coords: $e");
      return null;
    }
  }
}