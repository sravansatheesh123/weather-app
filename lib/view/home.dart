import 'package:flutter/material.dart';
import 'package:weather_app/view/home_screen.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      backgroundColor: Colors.blue[900],
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: height * 0.3),
            Center(
              child: Image.asset(
                'assets/img/Group 3435.png',
                height: height * 0.20,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: height * 0.02),
            Text(
              'Weather',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: width * 0.16,
              ),
            ),
            Text(
              'ForeCasts',
              style: TextStyle(
                color: const Color(0xFFDDB130),
                fontSize: width * 0.06,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: height * 0.04),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDDB130),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.25,
                  vertical: height * 0.018,
                ),
              ),
              child: Text(
                'Get Started',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: width * 0.05,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
