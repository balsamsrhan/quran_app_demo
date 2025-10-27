import 'package:flutter/material.dart';
import 'package:quran_app_demo/model/ayah_model.dart';


class AyahCard extends StatelessWidget {
  final AyahModel ayah;
  final VoidCallback onTap;

  const AyahCard({
    super.key,
    required this.ayah,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 16,
                child: Text('${ayah.numberInSurah}'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  ayah.text,
                  style: const TextStyle(
                    fontSize: 18,
                    height: 1.8,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}