class Weather {
  final double temperature;
  final double minTemperature;
  final double maxTemperature;
  final int weatherCode;
  final String cityName;
  final DateTime date;

  Weather({
    required this.temperature,
    required this.minTemperature,
    required this.maxTemperature,
    required this.weatherCode,
    required this.cityName,
    required this.date,
  });

  factory Weather.fromJson(Map<String, dynamic> json, String cityName) {
    return Weather(
      temperature: json['current']['temperature_2m'].toDouble(),
      minTemperature: json['daily']['temperature_2m_min'][0].toDouble(),
      maxTemperature: json['daily']['temperature_2m_max'][0].toDouble(),
      weatherCode: json['current']['weather_code'],
      cityName: cityName,
      date: DateTime.now(),
    );
  }

  String get weatherEmoji {
    switch (weatherCode) {
      case 0:
        return '☀️'; // Clear sky
      case 1:
      case 2:
      case 3:
        return '🌤️'; // Partly cloudy
      case 45:
      case 48:
        return '🌫️'; // Fog
      case 51:
      case 53:
      case 55:
        return '🌦️'; // Drizzle
      case 56:
      case 57:
        return '🌨️'; // Freezing drizzle
      case 61:
      case 63:
      case 65:
        return '🌧️'; // Rain
      case 66:
      case 67:
        return '🌨️'; // Freezing rain
      case 71:
      case 73:
      case 75:
        return '🌨️'; // Snow
      case 77:
        return '🌨️'; // Snow grains
      case 80:
      case 81:
      case 82:
        return '🌧️'; // Rain showers
      case 85:
      case 86:
        return '🌨️'; // Snow showers
      case 95:
        return '⛈️'; // Thunderstorm
      case 96:
      case 99:
        return '⛈️'; // Thunderstorm with hail
      default:
        return '🌤️';
    }
  }

  double getTemperatureInUnit(bool isFahrenheit) {
    if (isFahrenheit) {
      return (temperature * 9 / 5) + 32;
    }
    return temperature;
  }

  double getMinTemperatureInUnit(bool isFahrenheit) {
    if (isFahrenheit) {
      return (minTemperature * 9 / 5) + 32;
    }
    return minTemperature;
  }

  double getMaxTemperatureInUnit(bool isFahrenheit) {
    if (isFahrenheit) {
      return (maxTemperature * 9 / 5) + 32;
    }
    return maxTemperature;
  }
}
