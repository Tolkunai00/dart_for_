void main() {
  String tariff = 'Комфорт';
  double distance = 10;
  double price = 0;

  if (tariff == 'Эконом') {
    price = distance * 15;
  } else if (tariff == 'Комфорт') {
    price = distance * 25;
  } else if (tariff == 'Бизнес') {
    price = distance * 40;
  } else {
    print('Неизвестный тариф');
    return;
  }

  print('Тариф: $tariff');
  print('Расстояние: $distance км');
  print('Стоимость: $price сом');
}