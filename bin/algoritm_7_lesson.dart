void main() {
  int n = 50;
  int steps1 = 0;
  int steps2 = 0;

  // Один цикл — O(n)
  for (int i = 0; i < n; i++) {
    steps1++;
  }

  // Цикл внутри цикла — O(n²)
  for (int i = 0; i < n; i++) {
    for (int j = 0; j < n; j++) {
      steps2++;
    }
  }

  print('Один цикл: $steps1 шагов');
  print('Цикл в цикле: $steps2 шагов');
}