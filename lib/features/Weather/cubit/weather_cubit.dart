import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/features/Weather/cubit/weather_state.dart';
import '../data/model/weather_model.dart';
import '../data/repo/weather_repo.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final WeatherRepo weatherRepo = WeatherRepo();

  WeatherCubit() : super(WeatherInitial());

  Future<void> fetchWeatherByLocation(double lat, double lon) async {
    emit(WeatherLoading());
    try {
      final weather = await weatherRepo.getWeatherByCoords(lat, lon);
      if (weather != null) {
        emit(WeatherSuccess(weather));
      } else {
        _emitMockLocationData(lat, lon);
      }
    } catch (e) {
      _emitMockLocationData(lat, lon);
    }
  }

  void fetchWeather(String city) async {
    emit(WeatherLoading());
    try {
      final result = await weatherRepo.getWeather(city);
      if (result != null) {
        emit(WeatherSuccess(result));
      } else {
        _emitMockCityData(city);
      }
    } catch (e) {
      _emitMockCityData(city);
    }
  }

  void _emitMockLocationData(double lat, double lon) {
    emit(WeatherSuccess(
      WeatherModel(
        cityName: "Location: ${lat.toStringAsFixed(2)}, ${lon.toStringAsFixed(2)}",
        temp: 28.0,
        condition: "Cloudy",
        description: "Updating from Map...",
        humidity: 60,
        windSpeed: 3.5, pressure: 70,
      ),
    ));
  }

  void _emitMockCityData(String city) {
    emit(WeatherSuccess(
      WeatherModel(
        cityName: city,
        temp: 25.0,
        condition: "Sunny",
        description: "Waiting for API Activation",
        humidity: 45,
        windSpeed: 4.5, pressure: 70,
      ),
    ));
  }
}