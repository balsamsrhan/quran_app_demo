import 'package:flutter/material.dart';

class PrayerTimeCard extends StatelessWidget {
  final String prayerName;
  final String time;
  final int index;

  const PrayerTimeCard({
    super.key,
    required this.prayerName,
    required this.time,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {

    final List<IconData> prayerIcons = [
      Icons.nights_stay,
      Icons.wb_sunny,
      Icons.brightness_6,
      Icons.sunny_snowing,
      Icons.wb_cloudy,
      Icons.nightlight_round,
    ];

    final List<Color> prayerColors = [
      Colors.blue,
      Colors.orange,
      Colors.yellow,
      Colors.orange,
      Colors.red,
      Colors.purple,
    ];

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: prayerColors[index].withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            prayerIcons[index],
            color: prayerColors[index],
            size: 20,
          ),
        ),
        title: Text(
          prayerName,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: prayerColors[index].withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            time,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: prayerColors[index],
            ),
          ),
        ),
      ),
    );
  }
}