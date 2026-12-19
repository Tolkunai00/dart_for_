void main() {
  List<int> prices = [150, 300, 50, 700, 250, 900, 100, 450, 600, 200];

  int min = prices[0];
  int max = prices[0];

  int minIndex = 0;
  int maxIndex = 0;

  for (int i = 0; i < prices.length; i++) {
    if (prices[i] < min) {
      min = prices[i];
      minIndex = i;
    }

    if (prices[i] > max) {
      max = prices[i];
      maxIndex = i;
    }
  }

  print('Самый дешёвый товар: $min сом');
  print('Номер товара: ${minIndex + 1}');

  print('Самый дорогой товар: $max сом');
  print('Номер товара: ${maxIndex + 1}');
}