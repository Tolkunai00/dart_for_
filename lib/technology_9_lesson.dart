void main() {
  List<int> temperatures = [5, 8, 3, 7, 10, 4, 5];

  int sum = 0;
  int min = temperatures[0];

  for (int t in temperatures) {
    sum += t;

    if (t < min) {
      min = t;
    }
  }

  double average = sum / temperatures.length;

  print('Температуры: $temperatures');
  print('Средняя температура: $average');
  print('Самая низкая температура: $min');
}