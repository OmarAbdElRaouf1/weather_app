import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  WeatherService(this.dio);
  final String baseUrl = 'http://api.weatherapi.com/v1';
  final String apiKey = '9f27795a031e480d9d9110510253004';
  final Dio dio;

  Future<WeatherModel> getCurrentWeather({required String cityName}) async {
    try {
      Response response = await dio.get('$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1&aqi=no&alerts=no');
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      // Handle Dio-specific exceptions مهمه جدا
      final String error = e.response?.data['error']['message'] ?? "oops something went wrong";
      throw Exception(error.toString());
    } catch (e) {
      log(e.toString());
      // Handle other types of exceptions بردو مهمه عشان بقيه ال
      throw Exception("oops something went wrong 2");
    }
  }
}
