void main() {
  int year = 2024;

  if (year % 400 == 0) {
    print('Високосный год');
  } else if (year % 100 == 0) {
    print('Не високосный год');
  } else if (year % 4 == 0) {
    print('Високосный год');
  } else {
    print('Не високосный год');
  }
}