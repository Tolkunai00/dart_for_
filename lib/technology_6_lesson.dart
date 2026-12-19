void main() {
  // 1. Сумма нечётных чисел до N
  int n = 10;
  int sum = 0;

  for (int i = 1; i <= n; i++) {
    if (i % 2 != 0) {
      sum += i;
    }
  }

  print('Сумма нечётных чисел: $sum');

  // 2. Количество цифр числа
  int number = 12345;
  int count = 0;

  do {
    number ~/= 10;
    count++;
  } while (number > 0);

  print('Количество цифр: $count');

  // 3. Ёлочка
  int height = 5;

  for (int i = 1; i <= height; i++) {
    String row = '';

    for (int j = 0; j < height - i; j++) {
      row += ' ';
    }

    for (int j = 0; j < 2 * i - 1; j++) {
      row += '*';
    }

    print(row);
  }
}