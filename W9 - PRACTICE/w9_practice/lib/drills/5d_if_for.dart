// Problem: child is red. Fix it with a switch this time.
// Fix: Used a switch expression to pick the Icon before returning Center.
//
// switch (weather) {
//   case Weather.sunny:
//     ...
//   case Weather.cloudy:
//     ...
// }

import 'package:flutter/material.dart';

enum Weather { sunny, cloudy, rainy }

class WeatherIcon extends StatelessWidget {
  const WeatherIcon({super.key, required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {
    final Widget icon = switch (weather) {
      Weather.sunny => const Icon(Icons.wb_sunny),
      Weather.cloudy => const Icon(Icons.cloud),
      Weather.rainy => const Icon(Icons.umbrella),
    };

    return Center(child: icon);
  }
}
