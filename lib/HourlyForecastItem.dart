import  'package:flutter/material.dart';


class HourlyForecastItem extends StatelessWidget {
  final String time;
  final String tempareture;
  final IconData icon;

  const HourlyForecastItem
  ({
    super.key, required this.time, required this.tempareture,  required this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(2.0),
            child: Column(
              children: [
                Text(
                  time,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 3),
                Icon(icon, size: 20),
                SizedBox(height: 3),
                Text(
                  tempareture,
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
