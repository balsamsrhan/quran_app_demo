import 'package:flutter/foundation.dart';
import 'package:quran_app_demo/model/ayah_model.dart';
import 'package:quran_app_demo/model/surah_model.dart';
import 'package:quran_app_demo/services/api_services.dart';

class QuranProvider with ChangeNotifier {
  List<SurahModel> _surahs = [];
  bool _isLoading = false;

  List<SurahModel> get surahs => _surahs;
  bool get isLoading => _isLoading;

  Future<void> fetchSurahs() async {
    if (_surahs.isNotEmpty) return;

    _isLoading = true;
    notifyListeners();

    try {
      _surahs = await QuranApiService().fetchSurahs();
      if (kDebugMode) {
        print('Surahs loaded: ${_surahs.length}');
      }
    } catch (e) {
      if (kDebugMode) print('Error fetching surahs: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<List<AyahModel>> getAyahsBySurah(int surahNumber) async {
    try {
      final ayahData = await QuranApiService().fetchAyahsBySurah(surahNumber);
      final ayahs = ayahData.map((json) => AyahModel.fromJson(json)).toList();

      if (kDebugMode) print('Ayahs for Surah $surahNumber: ${ayahs.length}');
      return ayahs.isEmpty
          ? [
        AyahModel(
          numberInSurah: 0,
          text: 'لا توجد آيات',
          juz: 0,
          page: 0,
        )
      ]
          : ayahs;
    } catch (e) {
      if (kDebugMode) print('Error fetching Ayahs for Surah $surahNumber: $e');
      return [
        AyahModel(
          numberInSurah: 0,
          text: 'لا توجد آيات',
          juz: 0,
          page: 0,
        )
      ];
    }
  }
}