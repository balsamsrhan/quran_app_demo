import 'package:just_audio/just_audio.dart';
import 'package:flutter/material.dart';
import 'package:quran_app_demo/model/surah_model.dart';
import 'package:quran_app_demo/services/api_services.dart';

class SurahDetailScreen extends StatefulWidget {
  final SurahModel surah;
  const SurahDetailScreen({super.key, required this.surah});

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  final QuranApiService _api = QuranApiService();
  List<Map<String, dynamic>> _ayahs = [];
  List<Map<String, dynamic>> _filteredAyahs = [];
  bool _isLoading = true;
  bool _hasError = false;
  final AudioPlayer _player = AudioPlayer();
  int? _currentPlayingAyah;

  @override
  void initState() {
    super.initState();
    _loadAyahs();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _loadAyahs() async {
    try {
      final ayahs = await _api.fetchAyahsBySurah(widget.surah.number);
      setState(() {
        _ayahs = ayahs.cast<Map<String, dynamic>>();
        _filteredAyahs = ayahs.cast<Map<String, dynamic>>();
        _isLoading = false;
      });
    } catch (_) {
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  String normalizeArabic(String text) {
    final diacritics = RegExp(r'[\u0610-\u061A\u064B-\u065F\u06D6-\u06ED]');
    text = text.replaceAll(diacritics, '');
    const replacements = {'أ': 'ا', 'إ': 'ا', 'آ': 'ا', 'ٱ': 'ا', 'ى': 'ي', 'ئ': 'ي', 'ؤ': 'و', 'ة': 'ه', 'ٰ': ''};
    replacements.forEach((k, v) {
      text = text.replaceAll(k, v);
    });
    return text;
  }

  void _filterAyahs(String query) {
    final q = normalizeArabic(query.trim().toLowerCase());
    setState(() {
      _filteredAyahs = q.isEmpty
          ? _ayahs
          : _ayahs.where((a) {
        final text = normalizeArabic(a['text'].toString().toLowerCase());
        return text.contains(q);
      }).toList();
    });
  }

  Future<void> _playAyahAudio(int ayahNumber) async {
    final url = 'https://cdn.alquran.cloud/media/audio/ayah/ar.alafasy/$ayahNumber';
    try {
      if (_currentPlayingAyah == ayahNumber) {
        await _player.stop();
        setState(() => _currentPlayingAyah = null);
      } else {
        await _player.setUrl(url);
        _player.play();
        setState(() => _currentPlayingAyah = ayahNumber);

        _player.playerStateStream.listen((state) {
          if (state.processingState == ProcessingState.completed) {
            setState(() => _currentPlayingAyah = null);
          }
        });
      }
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('حدث خطأ أثناء تشغيل الصوت')),
      );
    }
  }

  void _showTafsirBottomSheet(Map<String, dynamic> ayah) async {
    final ayahNumber = ayah['number'] ?? ayah['numberInQuran'] ?? ayah['numberInSurah'];
    String tafsirText = 'جاري التحميل...';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (_) => StatefulBuilder(
        builder: (context, setSheetState) {
          _api.fetchTafsir(widget.surah.number,).then((text) {
            setSheetState(() {
              tafsirText = text;
            });
          }).catchError((_) {
            setSheetState(() {
              tafsirText = 'لا يوجد تفسير لهذه الآية';
            });
          });

          final isPlaying = _currentPlayingAyah == ayahNumber;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'الآية ${ayah['numberInSurah']}: ${ayah['text']}',
                  textAlign: TextAlign.right,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(
                  tafsirText,
                  textAlign: TextAlign.right,
                  style: const TextStyle(fontSize: 18, height: 1.6),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    backgroundColor: Colors.teal.shade400,
                    elevation: 5,
                    shadowColor: Colors.tealAccent.withOpacity(0.5),
                  ),
                  icon: Icon(
                    isPlaying ? Icons.stop_circle : Icons.play_circle_fill,
                    size: 28,
                    color: Colors.white,
                  ),
                  label: Text(
                    isPlaying ? 'إيقاف' : 'تشغيل الصوت',
                    style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  onPressed: () => _playAyahAudio(ayahNumber),
                ),

                const SizedBox(height: 12),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_hasError) {
      return const Scaffold(
        body: Center(child: Text('حدث خطأ أثناء تحميل الآيات')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.surah.name),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                hintText: 'ابحث عن آية...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: _filterAyahs,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Wrap(
                  runSpacing: 10,
                  children: _filteredAyahs.map((ayah) {
                    final ayahNumber = ayah['number'] ?? ayah['numberInQuran'] ?? ayah['numberInSurah'];

                    return GestureDetector(
                      onTap: () => _showTafsirBottomSheet(ayah),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Expanded(
                            child: RichText(
                              textAlign: TextAlign.right,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '${ayah['text']} ',
                                    style: const TextStyle(
                                      fontSize: 22,
                                      color: Colors.black87,
                                      height: 1.8,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '(${ayah['numberInSurah']})',
                                    style: const TextStyle(
                                      color: Colors.teal,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
