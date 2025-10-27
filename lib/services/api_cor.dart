
class ApiUrls {
  static const baseUrl = 'https://api.alquran.cloud/v1';
  static const meta = '$baseUrl/meta';
  static String surah(int number) =>
      '$baseUrl/surah/$number/editions/quran-uthmani';
}
