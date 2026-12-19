void main() {
  List<List<int>> sales = [
    [100, 200, 150, 300, 250, 400, 500],
    [200, 300, 250, 400, 350, 500, 600],
    [150, 100, 200, 250, 300, 350, 400],
  ];

  int max = 0;
  int bestShop = 0;

  for (int i = 0; i < sales.length; i++) {
    int sum = 0;

    for (int j = 0; j < sales[i].length; j++) {
      sum += sales[i][j];
    }

    print('Магазин ${i + 1}: $sum сом');

    if (sum > max) {
      max = sum;
      bestShop = i + 1;
    }
  }

  print('Лучший магазин: $bestShop');
  print('Общая сумма продаж: $max сом');
}