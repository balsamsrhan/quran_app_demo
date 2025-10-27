class AyahModel {
  final int numberInSurah;
  final String text;
  final int juz;
  final int page;

  AyahModel({
    required this.numberInSurah,
    required this.text,
    required this.juz,
    required this.page,
  });

  factory AyahModel.fromJson(Map<String, dynamic> json) {
    return AyahModel(
      numberInSurah: json['numberInSurah'],
      text: json['text'],
      juz: json['juz'],
      page: json['page'],
    );
  }
}
