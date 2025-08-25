import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/weather_cubit.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/models/weather_model.dart';

import 'package:flutter/material.dart';

class WeatherInfoBody extends StatelessWidget {
  WeatherModel weatherModel;
  WeatherInfoBody({super.key, required this.weatherModel});
  @override
  Widget build(BuildContext context) {
    BlocProvider.of<WeatherCubit>(context).weatherModel?.weatherCondition;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            getColor(weatherModel.weatherCondition),
            getColor(weatherModel.weatherCondition)[300]!,
            getColor(weatherModel.weatherCondition)[200]!,
            getColor(weatherModel.weatherCondition)[100]!,
            getColor(weatherModel.weatherCondition)[50]!,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              weatherModel.cityName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 32,
              ),
            ),
            Text(
              'Updated at: ${weatherModel.date.hour}:${weatherModel.date.minute.toString().padLeft(2, '0')}',
              style: const TextStyle(
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.network(
                  "https:${weatherModel.image}",
                  width: 120,
                  height: 120,
                  fit: BoxFit.fill,
                ),
                Text(
                  '${weatherModel.temp.round()}°C',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 32,
                  ),
                ),
                Column(
                  children: [
                    Text(
                      'Max: ${weatherModel.maxTemp.round()}°C',
                      style: const TextStyle(fontSize: 20),
                    ),
                    Text(
                      'Min: ${weatherModel.minTemp.round()}°C',
                      style: const TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              weatherModel.weatherCondition,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 32,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
