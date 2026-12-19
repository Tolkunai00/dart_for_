void main() {
  // 1. Расчёт оплаты за электричество
  int oldValue = 1200;
  int newValue = 1350;
  double tariff = 1.5;

  int consumption = newValue - oldValue;
  double total = consumption * tariff;

  print('Расход электричества: $consumption кВт·ч');
  print('Сумма к оплате: $total сом');

  // 2. Логические выражения
  print(10 > 5 && 8 > 3);   // true
  print(5 > 10 || 7 == 7);  // true
  print(!(10 == 10));       // false
  print(8 > 2 && 3 > 6);    // false
  print(4 != 5 || 2 > 9);   // true
}