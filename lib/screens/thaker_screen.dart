import 'package:flutter/material.dart';
import 'package:quran_app_demo/model/athkar_model.dart';

class AdhkarScreen extends StatefulWidget {
  const AdhkarScreen({super.key});

  @override
  State<AdhkarScreen> createState() => _AdhkarScreenState();
}

class _AdhkarScreenState extends State<AdhkarScreen> {
  final List<Dhikr> _adhkar = [
    Dhikr(text: 'سبحان الله'),
    Dhikr(text: 'الحمد لله'),
    Dhikr(text: 'الله أكبر'),
    Dhikr(text: 'لا إله إلا الله'),
    Dhikr(text: 'أستغفر الله العظيم'),
    Dhikr(text: 'اللهم صل على محمد'),
  ];

  String _selectedDhikr = 'أستغفر الله العظيم';
  int _counter = 0;

  void _incrementCounter() {
    setState(() => _counter++);
  }

  void _resetCounter() {
    setState(() => _counter = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الأذكار'), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              "اللهم أعني على ذكرك وحسن عباذتك . ",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            DropdownButton<String>(
              value: _selectedDhikr,
              items: _adhkar.map((dhikr) {
                return DropdownMenuItem<String>(
                  value: dhikr.text,
                  child: Text(dhikr.text),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedDhikr = value!;
                  _counter = 0;
                });
              },
            ),
            const SizedBox(height: 40),
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                    colors: [Colors.teal.shade300, Colors.teal.shade600],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4))
                ],
              ),
              child: Center(
                child: Text(
                  _selectedDhikr,
                  style: const TextStyle(color: Colors.white, fontSize: 20),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              '$_counter',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _incrementCounter,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal.shade600,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  ),
                  child: const Text('تسبيح ',
                      style: TextStyle(fontSize: 18, color: Colors.black)),
                ),
                ElevatedButton(
                  onPressed: _resetCounter,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal.shade300,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  ),
                  child: const Text('إعادة ',
                      style: TextStyle(fontSize: 18, color: Colors.black)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
