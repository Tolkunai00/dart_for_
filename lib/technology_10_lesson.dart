void main() {
  List<String> items = ['5', 'x', '10', '7a'];
  int sum = 0;

  for (String item in items) {
    int? number = int.tryParse(item);

    if (number != null) {
      sum += number;
      print('$item — число');
    } else {
      print('$item — не число');
    }
  }

  print('Сумма чисел: $sum');
}