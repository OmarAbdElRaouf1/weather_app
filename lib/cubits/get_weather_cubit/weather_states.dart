import 'package:weather_app/models/weather_model.dart';

class WeatherState {}

class WeatherLoadingState extends WeatherState {}

class WeatherInitialState extends WeatherState {}

class WeatherSuccessState extends WeatherState {
  final WeatherModel weatherModel;

  WeatherSuccessState(
    this.weatherModel,
  );
}

class WeatherFailureState extends WeatherState {
  final String errmessage;

  WeatherFailureState(this.errmessage);
}
