import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/controller/weathere_controller.dart';
import '../controller/news_controller.dart';
import 'news_screen.dart';

class HomeScreen extends StatelessWidget {
  final TextEditingController cityController = TextEditingController(
    text: "London",
  );
  final WeatherController weatherController = Get.put(WeatherController());
  final NewsController newsController = Get.put(NewsController());

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      backgroundColor: Colors.blue[900],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(width * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Image.asset(
                    'assets/img/Group 3435.png',
                    height: height * 0.15,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: height * 0.02),
                Obx(() {
                  if (weatherController.isLoading.value) {
                    return const CircularProgressIndicator();
                  }
                  if (weatherController.weather.value == null) {
                    return Text(
                      "Enter a city to see weather",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: width * 0.045,
                      ),
                    );
                  }
                  final weather = weatherController.weather.value!;
                  return Column(
                    children: [
                      Text(
                        weather.city,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.07,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "${weather.temperature.toStringAsFixed(1)}°C",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "${weather.description}, Humidity: ${weather.humidity}%, Wind: ${weather.windSpeed} m/s",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: width * 0.04,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                }),
                SizedBox(height: height * 0.02),
                Center(
                  child: Image.asset(
                    'assets/img/House.png',
                    height: height * 0.20,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: height * 0.02),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: cityController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white10,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          hintText: "Enter city",
                          hintStyle: TextStyle(
                            color: Colors.white54,
                            fontSize: width * 0.04,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.02),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow[700],
                        foregroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.05,
                          vertical: height * 0.015,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () async {
                        await weatherController.loadWeatherByCity(cityController.text);
                        if (weatherController.weather.value != null) {
                          final weatherDesc = weatherController.weather.value!.description;
                          await newsController.loadNews(
                            cityController.text,
                            temperature: weatherController.weather.value!.temperature,
                          );                        }
                      },
                      child: Text(
                        "Search",
                        style: TextStyle(fontSize: width * 0.04),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),
                Obx(() {
                  if (weatherController.forecast.isEmpty) {
                    return const SizedBox();
                  }
                  return SizedBox(
                    height: height * 0.18,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: weatherController.forecast.length,
                      itemBuilder: (context, index) {
                        final day = weatherController.forecast[index];
                        return Container(
                          width: width * 0.25,
                          margin: EdgeInsets.only(right: width * 0.03),
                          padding: EdgeInsets.all(width * 0.03),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                DateFormat('EEE').format(day.date),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: width * 0.04,
                                ),
                              ),
                              SizedBox(height: height * 0.01),
                              Text(
                                "${day.temp.toStringAsFixed(1)}°C",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: height * 0.01),
                              Image.asset(
                                "assets/img/Group 3435.png",
                                height: height * 0.04,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }),
                SizedBox(height: height * 0.025),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blue[900],
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.12,
                      vertical: height * 0.018,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Get.to(() => NewsScreen());
                  },
                  child: Text(
                    "View News Headlines",
                    style: TextStyle(fontSize: width * 0.045),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
