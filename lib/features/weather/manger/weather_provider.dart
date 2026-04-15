import 'package:flutter/material.dart';
import 'package:weather_zag/core/network/api_helper.dart';
import 'package:weather_zag/features/weather/date/model/weatherdata_model.dart';

class WeatherProvider extends ChangeNotifier {
  final ApiHelper _apiHelper = ApiHelper();

  WeatherData? weatherData;
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchWeatherProvider(String city) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      weatherData = await _apiHelper.fetchWeather(city);
      
      if (weatherData == null) {
        errorMessage = "City not found";
      }
    } catch (e) {
      errorMessage = "Error fetching data";
    }

    isLoading = false;
    notifyListeners();
  }
}