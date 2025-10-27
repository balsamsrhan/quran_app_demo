import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:quran_app_demo/providers/providers.dart';
import 'package:quran_app_demo/widget/constant.dart';
import 'prayer_times_screen.dart';
import 'surah_screen.dart';
import 'thaker_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateFormat = DateFormat('EEEE، d MMMM yyyy', 'ar');
    final date = dateFormat.format(now);

    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              date,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),
            const Text(
              'إملأ يومك بالأذكار',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.2,
                children: [
                  _buildHomeCard(
                    context,
                    icon: Icons.book,
                    title: 'سور القرآن',
                    onTap: () {
                      Provider.of<QuranProvider>(context, listen: false).fetchSurahs();
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SurahListScreen()),
                      );
                    },
                  ),
                  _buildHomeCard(
                    context,
                    icon: Icons.favorite_outlined,
                    title: 'الأذكار',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  AdhkarScreen()),
                    ),
                  ),
                  _buildHomeCard(
                    context,
                    icon: Icons.schedule,
                    title: 'أوقات الصلاة',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PrayerTimesScreen()),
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

  Widget _buildHomeCard(
      BuildContext context, {
        required IconData icon,
        required String title,
        required VoidCallback onTap,

      }) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(icon, size: 40, color: Constants.primaryColorEnd),
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}