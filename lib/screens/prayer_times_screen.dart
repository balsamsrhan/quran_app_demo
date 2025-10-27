import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:quran_app_demo/widget/prayer_time_widget.dart';

class PrayerTimesScreen extends StatelessWidget {
  const PrayerTimesScreen({super.key});

  final Map<String, String> _prayerTimes = const {
    'الفجر': '05:00',
    'الشروق': '06:30',
    'الظهر': '12:00',
    'العصر': '15:00',
    'المغرب': '18:00',
    'العشاء': '19:30',
  };

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateFormat = DateFormat('EEEE، d MMMM yyyy', 'ar');
    final date = dateFormat.format(now);

    return Scaffold(
      appBar: AppBar(title: const Text('أوقات الصلاة'), centerTitle: true),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          Text(
            date,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),
          const Text(
            "من أحب لقاء الله أحب الله لقائه . ",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _prayerTimes.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final entry = _prayerTimes.entries.elementAt(index);
                return PrayerTimeCard(
                  prayerName: entry.key,
                  time: entry.value,
                  index: index,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
