import 'package:get/get.dart';
import '../model_class/weathere_model.dart';
import '../service/weathere_service.dart';

class WeatherController extends GetxController {
  var weather = Rxn<Weather>();
  var forecast = <Forecast>[].obs;
  var isLoading = false.obs;

  final WeatherService _weatherService = WeatherService();

  Future<void> loadWeatherByCity(String city) async {
    try {
      isLoading.value = true;
      weather.value = await _weatherService.fetchWeatherByCity(city);
      await loadForecastByCity(city);
    } catch (e) {
      print("Weather error: $e");
      weather.value = null;
      forecast.clear();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadForecastByCity(String city) async {
    try {
      final forecastData = await _weatherService.fetchForecastByCity(city);
      forecast.value = forecastData;
    } catch (e) {
      print("Forecast error: $e");
      forecast.clear();
    }
  }
}
