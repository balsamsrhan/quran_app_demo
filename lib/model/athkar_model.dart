class Dhikr {
  final String text;
  final int counter;

  Dhikr({required this.text, this.counter = 0});

  Dhikr copyWith({int? counter}) {
    return Dhikr(text: text, counter: counter ?? this.counter);
  }
}