class WeatherModel {
  Location? location;
  Current? current;
  Forecast? forecast;

  WeatherModel({this.location, this.current, this.forecast});

  WeatherModel.fromJson(Map<String, dynamic> json) {
    location =
    json['location'] != null ? Location.fromJson(json['location']) : null;
    current =
    json['current'] != null ? Current.fromJson(json['current']) : null;
    forecast =
    json['forecast'] != null ? Forecast.fromJson(json['forecast']) : null;
  }
}

class Location {
  String? name;
  String? region;
  String? country;
  String? localtime;

  Location({this.name, this.region, this.country, this.localtime});

  Location.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    region = json['region'];
    country = json['country'];
    localtime = json['localtime'];
  }
}

class Current {
  int? lastUpdatedEpoch;
  String? lastUpdated;
  double? tempC;
  double? windKph;
  double? feelslikeC;
  double? visKm;
  int? humidity;
  Condition? condition;
  int? isDay;

  Current({
    this.lastUpdatedEpoch,
    this.lastUpdated,
    this.tempC,
    this.windKph,
    this.feelslikeC,
    this.visKm,
    this.humidity,
    this.condition,
    this.isDay,
  });

  Current.fromJson(Map<String, dynamic> json) {
    lastUpdatedEpoch = json['last_updated_epoch'];
    lastUpdated = json['last_updated'];
    tempC = (json['temp_c'] as num?)?.toDouble();
    windKph = (json['wind_kph'] as num?)?.toDouble();
    feelslikeC = (json['feelslike_c'] as num?)?.toDouble();
    visKm = (json['vis_km'] as num?)?.toDouble();
    humidity = (json['humidity'] as num?)?.toInt();
    isDay = json['is_day'];
    condition = json['condition'] != null
        ? Condition.fromJson(json['condition'])
        : null;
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
  List<ForecastDay>? forecastday;

  Forecast({this.forecastday});

  Forecast.fromJson(Map<String, dynamic> json) {
    if (json['forecastday'] != null) {
      forecastday = <ForecastDay>[];
      json['forecastday'].forEach((v) {
        forecastday!.add(ForecastDay.fromJson(v));
      });
    }
  }
}

class ForecastDay {
  String? date;
  Day? day;
  List<Hour>? hour;

  ForecastDay({this.date, this.day, this.hour});

  ForecastDay.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    day = json['day'] != null ? Day.fromJson(json['day']) : null;

    if (json['hour'] != null) {
      hour = <Hour>[];
      json['hour'].forEach((v) {
        hour!.add(Hour.fromJson(v));
      });
    }
  }
}

class Day {
  double? maxtempC;
  double? mintempC;
  double? avgtempC;
  double? maxwindKph;
  int? dailyChanceOfRain;
  Condition? condition;

  Day({
    this.maxtempC,
    this.mintempC,
    this.avgtempC,
    this.maxwindKph,
    this.dailyChanceOfRain,
    this.condition,
  });

  Day.fromJson(Map<String, dynamic> json) {
    maxtempC = (json['maxtemp_c'] as num?)?.toDouble();
    mintempC = (json['mintemp_c'] as num?)?.toDouble();
    avgtempC = (json['avgtemp_c'] as num?)?.toDouble();
    maxwindKph = (json['maxwind_kph'] as num?)?.toDouble();
    dailyChanceOfRain = json['daily_chance_of_rain'];
    condition = json['condition'] != null
        ? Condition.fromJson(json['condition'])
        : null;
  }
}

class Hour {
  String? time;
  double? tempC;
  double? windKph;
  int? humidity;
  double? feelslikeC;
  Condition? condition;

  Hour({
    this.time,
    this.tempC,
    this.windKph,
    this.humidity,
    this.feelslikeC,
    this.condition,
  });

  Hour.fromJson(Map<String, dynamic> json) {
    time = json['time'];
    tempC = (json['temp_c'] as num?)?.toDouble();
    windKph = (json['wind_kph'] as num?)?.toDouble();
    humidity = (json['humidity'] as num?)?.toInt();
    feelslikeC = (json['feelslike_c'] as num?)?.toDouble();
    condition = json['condition'] != null
        ? Condition.fromJson(json['condition'])
        : null;
  }
}

