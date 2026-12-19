double celsiusToF(double c) {
  return c * 1.8 + 32;
}

void main() {
  print(celsiusToF(0));
  print(celsiusToF(25));
  print(celsiusToF(100));
}