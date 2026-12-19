void main() {
  String text = 'Я учусь в колледже';
  int count = 1;

  for (int i = 0; i < text.length; i++) {
    if (text[i] == ' ') {
      count++;
    }
  }

  print('Количество слов: $count');
}