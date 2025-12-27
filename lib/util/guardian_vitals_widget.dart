import 'package:flutter/material.dart';
import 'package:isis/theme/app_colors.dart';

class GuardianVitalsWidget extends StatelessWidget {
  final String iconPath;
  final String title;
  final String value;
  final Color color;
  final String unit;
  final String time = "12:45 10.06.2024"; //TODO dynamic time

  const GuardianVitalsWidget({
    super.key,
    required this.iconPath,
    required this.title,
    required this.value,
    required this.color,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        decoration: BoxDecoration(
          color: color,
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
            Row(
              children: [
                Image.asset(iconPath, height: 50, width: 50),
                Text("$title", style: TextStyle(color: AppColors.text)),
              ],
            ),
            Text(
              "${value}",
              style: TextStyle(fontSize: 40, color: AppColors.text),
            ),
            Text(
              "${unit}",
              style: TextStyle(fontSize: 15, color: AppColors.text),
            ),
            //TODO
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Ostatnia aktualizacja:\n${time}",
                style: TextStyle(fontSize: 10, color: AppColors.light_text),
              ),
            ),
            if (double.tryParse(value) != null && double.parse(value) > 80)
              Icon(Icons.healing, size: 25, color: Colors.red),
          ],
        ),
      ),
    );
  }
}
