import 'package:flutter/material.dart';
import 'package:quran_app_demo/model/surah_model.dart';
import 'package:quran_app_demo/services/api_services.dart';
import 'package:quran_app_demo/widget/surah_card.dart';

import 'ayahs_screen.dart';

class SurahListScreen extends StatefulWidget {
  const SurahListScreen({super.key});
  @override
  State<SurahListScreen> createState() => _SurahListScreenState();
}

class _SurahListScreenState extends State<SurahListScreen> {
  final QuranApiService _api = QuranApiService();
  List<SurahModel> _allSurahs = [];
  List<SurahModel> _filteredSurahs = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadSurahs();
  }

  Future<void> _loadSurahs() async {
    try {
      final surahs = await _api.fetchSurahs();
      setState(() {
        _allSurahs = surahs;
        _filteredSurahs = surahs;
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
    const replacements = {'أ':'ا','إ':'ا','آ':'ا','ٱ':'ا','ى':'ي','ئ':'ي','ؤ':'و','ة':'ه','ٰ':''};
    replacements.forEach((k,v){text=text.replaceAll(k,v);});
    return text;
  }

  void _filterSurahs(String query) {
    final q = normalizeArabic(query.trim().toLowerCase());
    setState(() {
      _filteredSurahs = q.isEmpty
          ? _allSurahs
          : _allSurahs.where((s){
        final nameAr = normalizeArabic(s.name.toLowerCase());
        return nameAr.contains(q) ;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    if(_isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if(_hasError) return const Scaffold(body: Center(child: Text('حدث خطأ أثناء تحميل السور')));

    return Scaffold(
      appBar: AppBar(title: const Text('القرآن الكريم'), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                hintText: 'ابحث عن سورة...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: _filterSurahs,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredSurahs.length,
              itemBuilder: (context,index){
                final surah = _filteredSurahs[index];
                return SurahCard(
                  onTap: ()=>Navigator.push(context, MaterialPageRoute(builder: (_)=>SurahDetailScreen(surah: surah))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${surah.number}. ${surah.name}', style: const TextStyle(color: Colors.white,fontSize:18,fontWeight: FontWeight.bold)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                surah.revelationType.toLowerCase() == 'meccan'
                                    ? 'assets/images/mecca.png'
                                    : 'assets/images/madina.png',
                                width: 20,
                                height: 20,
                              ),
                              const SizedBox(width: 4),
                            ],
                          ),

                          Text('آياتها : ${surah.numberOfAyahs}',
                              style: const TextStyle(color: Colors.white70,fontSize:12))
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
