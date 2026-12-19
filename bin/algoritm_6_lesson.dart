void main() {
  // 1. Ветвление: найти большее из двух чисел
  int a = 15;
  int b = 8;

  if (a > b) {
    print('Большее число: $a');
  } else if (b > a) {
    print('Большее число: $b');
  } else {
    print('Числа равны');
  }

  // 2. Цикл: сумма чисел от 1 до 10
  int sum = 0;

  for (int i = 1; i <= 10; i++) {
    sum += i;
  }

  print('Сумма чисел: $sum');
}