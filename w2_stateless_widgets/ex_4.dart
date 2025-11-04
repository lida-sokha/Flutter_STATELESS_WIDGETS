import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.menu, color: Colors.white,))
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            WeatherCard(city: City.PhnomPenh),
            const SizedBox(height: 15),
            WeatherCard(city: City.Paris),
            const SizedBox(height: 15),
            WeatherCard(city: City.Rome),
            const SizedBox(height: 15),
            WeatherCard(city: City.Toulous),
            const SizedBox(height: 15),

            WeatherCard(city: City.PhnomPenh),
            const SizedBox(height: 15),
            WeatherCard(city: City.Paris),
            const SizedBox(height: 15),
            WeatherCard(city: City.Rome),
            const SizedBox(height: 15),
            WeatherCard(city: City.Toulous),
            const SizedBox(height: 15),

            WeatherCard(city: City.PhnomPenh),
            const SizedBox(height: 15),
            WeatherCard(city: City.Paris),
            const SizedBox(height: 15),
            WeatherCard(city: City.Rome),
            const SizedBox(height: 15),
            WeatherCard(city: City.Toulous),
            const SizedBox(height: 15),
          ],
        ),
      ),
    ),
  );
}

enum City { PhnomPenh, Paris, Rome, Toulous }

class WeatherCard extends StatelessWidget {
  final City city;
  WeatherCard({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    late Color backgroundColor;
    String title;
    String min;
    String max;
    String image;
    String temperature;

    switch (city) {
      case City.PhnomPenh:
        image = "assets/images/cloudy.png";
        title = "PhnomPenh";
        min = "10.0°C";
        max = "30.0°C";
        temperature = "12.2°C";
        backgroundColor = Colors.purpleAccent;
        break;
      case City.Paris:
        image = "assets/images/sunnyCloudy.png";
        title = "Paris";
        min = "10.0°C";
        max = "40.0°C";
        temperature = "22.2°C";
        backgroundColor = Colors.greenAccent;
        break;
      case City.Rome:
        image = "assets/images/sunny.png";
        title = "Rome";
        min = "10.0°C";
        max = "40.0°C";
        temperature = "45.2°C";
        backgroundColor = Colors.redAccent;
        break;
      case City.Toulous:
        image = "assets/images/veryCloudy.png";
        title = "Toulous";
        min = "10.0°C";
        max = "40.0°C";
        temperature = "45.2°C";
        backgroundColor = Colors.orangeAccent;
        break;
    }
      return PhysicalModel(
        color: Colors.transparent,
        shadowColor: Colors.black,
        elevation: 10.0,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [backgroundColor, backgroundColor.withOpacity(0.8)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -80,
                top: -10,
                bottom: -10,
                child: Container(
                  width: 250,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Image.asset(image, height: 40),
                    ),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              min,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              max,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const Spacer(),

                    Text(
                      temperature,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
