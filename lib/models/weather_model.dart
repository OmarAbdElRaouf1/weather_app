class WeatherModel {
  final String cityName;
  final String? image;
  final double temp;
  final double maxTemp;
  final double minTemp;
  final String weatherCondition;
  final DateTime date;

  WeatherModel({
    required this.cityName,
    this.image,
    required this.temp,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherCondition,
    required this.date,
  });
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['location']['name'],
      temp: (json['forecast']['forecastday'][0]['day']['avgtemp_c'] as num).toDouble(),
      maxTemp: (json['forecast']['forecastday'][0]['day']['maxtemp_c'] as num).toDouble(),
      minTemp: (json['forecast']['forecastday'][0]['day']['mintemp_c'] as num).toDouble(),
      weatherCondition: json['forecast']['forecastday'][0]['day']['condition']['text'],
      image: json['forecast']['forecastday'][0]['day']['condition']['icon'],
      date: DateTime.parse(json['current']['last_updated']),
    );
  }
}
