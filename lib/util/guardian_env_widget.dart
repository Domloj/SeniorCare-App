import 'package:flutter/material.dart';
import 'package:isis/theme/app_colors.dart';

class GuardianEnvWidget extends StatelessWidget {
  final String time;
  final String co2;
  final String co;
  final String temperature;
  final String humidity;
  final String pressure;

  const GuardianEnvWidget({
    super.key,
    required this.time,
    required this.co2,
    required this.co,
    required this.temperature,
    required this.humidity,
    required this.pressure,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.homeWidget,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(25, 0, 0, 0), // kolor cienia
              blurRadius: 10, // rozmycie
              spreadRadius: 2, // rozszerzenie
              offset: Offset(0, 4), // przesunięcie cienia
            ),
          ],
        ),
        child: Column(
          children: [
            //TODO dynamic values
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 20.0,
                horizontal: 105,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.house_outlined, size: 50, color: AppColors.text),
                  Text(
                    "CO2: ${co2} ppm",
                    style: TextStyle(fontSize: 15, color: AppColors.text),
                  ),
                  Text(
                    "CO: ${co}",
                    style: TextStyle(fontSize: 15, color: AppColors.text),
                  ),
                  Text(
                    "Temp.: ${temperature} °C",
                    style: TextStyle(fontSize: 15, color: AppColors.text),
                  ),
                  Text(
                    "Wilgotność: ${humidity} %",
                    style: TextStyle(fontSize: 15, color: AppColors.text),
                  ),
                  Text(
                    "Ciśnienie: ${pressure} hPa",
                    style: TextStyle(fontSize: 15, color: AppColors.text),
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
