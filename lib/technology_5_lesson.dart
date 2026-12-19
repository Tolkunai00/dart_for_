void calculate(double price, bool hasCard) {
  int discount = 0;

  if (price >= 5000 && hasCard) {
    discount = 20;
  } else if (price >= 5000) {
    discount = 10;
  } else if (hasCard) {
    discount = 5;
  } else {
    discount = 0;
  }

  double total = price - (price * discount / 100);

  print('Скидка: $discount%');
  print('К оплате: $total сом');
}

void main() {
  calculate(6000, true);
  calculate(6000, false);
  calculate(3000, true);
  calculate(3000, false);
}