class Car {
  String brand;
  int year;
  String color;

  Car(this.brand, this.year, this.color);
}

void main() {
  Car car1 = Car('BMW', 2020, 'Чёрный');
  Car car2 = Car('Toyota', 2022, 'Белый');
  Car car3 = Car('Mercedes', 2024, 'Серый');

  print('${car1.brand}, ${car1.year}, ${car1.color}');
  print('${car2.brand}, ${car2.year}, ${car2.color}');
  print('${car3.brand}, ${car3.year}, ${car3.color}');
}