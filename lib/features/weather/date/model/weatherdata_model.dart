class WeatherData {
  Location? location;
  Current? current;
  Forecast? forecast;

  WeatherData({this.location, this.current, this.forecast});

  WeatherData.fromJson(Map<String, dynamic> json) {
    location = json['location'] != null ? Location.fromJson(json['location']) : null;
    current = json['current'] != null ? Current.fromJson(json['current']) : null;
    forecast = json['forecast'] != null ? Forecast.fromJson(json['forecast']) : null;
  }
}

class Location {
  String? name;
  String? country;

  Location({this.name, this.country});

  Location.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    country = json['country'];
  }
}

class Current {
  double? tempC;
  Condition? condition;
  double? windKph;
  int? humidity;

  Current({this.tempC, this.condition, this.windKph, this.humidity});

  Current.fromJson(Map<String, dynamic> json) {
    tempC = json['temp_c'];
    condition = json['condition'] != null ? Condition.fromJson(json['condition']) : null;
    windKph = json['wind_kph'];
    humidity = json['humidity'];
  }
}

class Condition {
  String? text;
  String? icon;

  Condition({this.text, this.icon});

  Condition.fromJson(Map<String, dynamic> json) {
    text = json['text'];
    icon = json['icon'];
  }
}

class Forecast {
  List<Forecastday>? forecastday;

  Forecast({this.forecastday});

  Forecast.fromJson(Map<String, dynamic> json) {
    if (json['forecastday'] != null) {
      forecastday = <Forecastday>[];
      json['forecastday'].forEach((v) {
        forecastday!.add(Forecastday.fromJson(v));
      });
    }
  }
}

class Forecastday {
  String? date;
  Day? day;

  Forecastday({this.date, this.day});

  Forecastday.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    day = json['day'] != null ? Day.fromJson(json['day']) : null;
  }
}

class Day {
  double? maxtempC;
  double? mintempC;
  Condition? condition;

  Day({this.maxtempC, this.mintempC, this.condition});

  Day.fromJson(Map<String, dynamic> json) {
    maxtempC = json['maxtemp_c'];
    mintempC = json['mintemp_c'];
    condition = json['condition'] != null ? Condition.fromJson(json['condition']) : null;
  }
}
String getDayName(String date) {
  DateTime parsedDate = DateTime.parse(date);
  List<String> days = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
  return days[parsedDate.weekday % 7];
}