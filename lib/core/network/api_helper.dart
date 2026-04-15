import 'package:dio/dio.dart';
import 'package:weather_zag/core/network/end_points.dart';
import 'package:weather_zag/features/weather/date/model/weatherdata_model.dart';

class ApiHelper {
  final Dio _dio = Dio();


  Future<WeatherData?> fetchWeather(String cityName) async {
    try {
      final response = await _dio.get(
        EndPoints.weather,
        queryParameters: {
          'key': '62f191cb9afd4a08bce124231261504',
          'q': cityName,
          'days': 7,
          'aqi': 'no',
          'alerts': 'no',
        },
      );

      if (response.statusCode == 200) {
        return WeatherData.fromJson(response.data);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}