class WeatherModel {
  final String cityName;
  final double temp;
  final String condition;
  final String description;
  final int humidity;
  final double pressure;
  final double windSpeed;

  WeatherModel({
    required this.cityName, required this.temp, required this.condition,
    required this.description, required this.humidity, required this.pressure,
    required this.windSpeed,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'],
      temp: (json['main']['temp'] as num).toDouble(),
      condition: json['weather'][0]['main'] ?? '',
      description: json['weather'][0]['description'] ?? '',
      humidity: (json['main']['humidity'] as num).toInt(),
      pressure: (json['main']['pressure'] as num).toDouble(),
      windSpeed: (json['wind']['speed'] as num).toDouble(),
    );
  }
}