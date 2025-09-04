import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';  // Add this import
import 'package:weather_app/view/home.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(const WeatherNewsApp());
}

class WeatherNewsApp extends StatelessWidget {
  const WeatherNewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather & News Aggregator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const Home(),
    );
  }
}
