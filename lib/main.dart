import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/Views/home_view.dart';
import 'package:weather_app/cubits/get_weather_cubit/weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/weather_states.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => WeatherCubit(),
      child: const WeatherApp(),
    ),
  );
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherCubit, WeatherState>(
      builder: (context, state) {
        return MaterialApp(
          theme: ThemeData(
            brightness: Brightness.light,
            appBarTheme: AppBarTheme(
              backgroundColor: getColor(BlocProvider.of<WeatherCubit>(context).weatherModel?.weatherCondition),
              foregroundColor: Colors.white,
            ),
          ),
          debugShowCheckedModeBanner: false,
          title: 'Weather',
          home: HomeView(),
        );
      },
    );
  }
}

MaterialColor getColor(String? condition) {
  if (condition == null) {
    return Colors.blue; // Default color for unknown conditions
  }
  switch (condition) {
    case 'Sunny':
    case 'Clear':
      return Colors.orange;
    case 'Partly cloudy':
      return Colors.amber;
    case 'Cloudy':
    case 'Overcast':
      return Colors.grey;
    case 'Mist':
    case 'Fog':
    case 'Freezing fog':
      return Colors.blueGrey;
    case 'Patchy rain nearby':
    case 'Light rain':
    case 'Patchy light rain':
    case 'Partly Cloudy':
    case 'Patchy light drizzle':
    case 'Light drizzle':
    case 'Light rain shower':
    case 'Patchy light rain with thunder':
      return Colors.teal;
    case 'Moderate rain':
    case 'Moderate rain at times':
    case 'Moderate or heavy rain shower':
    case 'Moderate or heavy rain with thunder':
    case 'Heavy rain':
    case 'Heavy rain at times':
    case 'Torrential rain shower':
      return Colors.blue;
    case 'Patchy snow possible':
    case 'Light snow':
    case 'Patchy light snow':
    case 'Patchy moderate snow':
    case 'Moderate snow':
    case 'Patchy heavy snow':
    case 'Heavy snow':
    case 'Light snow showers':
    case 'Moderate or heavy snow showers':
    case 'Patchy light snow with thunder':
    case 'Moderate or heavy snow with thunder':
      return Colors.indigo;
    case 'Thundery outbreaks possible':
    case 'Thunder':
      return Colors.deepPurple;
    case 'Patchy sleet possible':
    case 'Light sleet':
    case 'Moderate or heavy sleet':
    case 'Light sleet showers':
    case 'Moderate or heavy sleet showers':
      return Colors.teal;
    case 'Ice pellets':
    case 'Light showers of ice pellets':
    case 'Moderate or heavy showers of ice pellets':
      return Colors.cyan;
    case 'Freezing drizzle':
    case 'Patchy freezing drizzle possible':
    case 'Light freezing rain':
    case 'Moderate or heavy freezing rain':
    case 'Heavy freezing drizzle':
      return Colors.lightBlue;
    case 'Blowing snow':
    case 'Blizzard':
      return Colors.red;
    default:
      return Colors.blue; // Default color for unknown conditions
  }
}
