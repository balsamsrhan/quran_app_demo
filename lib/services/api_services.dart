import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quran_app_demo/model/surah_model.dart';



class QuranApiService {

  Future<List<SurahModel>> fetchSurahs() async {
    final response = await http.get(Uri.parse('https://api.alquran.cloud/v1/surah'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body)['data'];
      return data.map((e) => SurahModel.fromJson(e)).toList();
    }
    throw Exception('فشل تحميل السور');
  }

  Future<List<Map<String, dynamic>>> fetchAyahsBySurah(int surahNumber) async {
    final response = await http.get(Uri.parse('https://api.alquran.cloud/v1/surah/$surahNumber'));
    if (response.statusCode == 200) {
      final List ayahs = jsonDecode(response.body)['data']['ayahs'];
      return List<Map<String, dynamic>>.from(ayahs);
    }
    throw Exception('فشل تحميل الآيات');
  }

  Future<String> fetchTafsir(int ayahNumber) async {
    final url = 'https://api.alquran.cloud/v1/ayah/$ayahNumber/editions/quran-uthmani,ar-tafseer';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final tafsir = jsonDecode(response.body)['data'][1]['text'];
      return tafsir ?? 'لا يوجد تفسير لهذه الآية';
    }
    throw Exception('فشل تحميل التفسير');
  }
}
