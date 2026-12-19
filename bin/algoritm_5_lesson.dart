void main() {
  // 1. Факториал числа
  int n = 5;
  int factorial = 1;

  for (int i = 1; i <= n; i++) {
    factorial *= i;
  }

  print('Факториал: $factorial');

  // 2. Сумма цифр числа
  int number = 123;
  int sum = 0;

  while (number > 0) {
    sum += number % 10;
    number ~/= 10;
  }

  print('Сумма цифр: $sum');

  // 3. Количество делителей
  int x = 12;
  int count = 0;

  for (int i = 1; i <= x; i++) {
    if (x % i == 0) {
      count++;
    }
  }

  print('Количество делителей: $count');
}