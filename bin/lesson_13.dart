class Thermostat {
  int _temperature = 20;

  void set(int value) {
    if (value >= 10 && value <= 30) {
      _temperature = value;
    }
  }

  int get temperature => _temperature;
}

void main() {
  Thermostat t = Thermostat();

  t.set(25);
  print(t.temperature);

  t.set(40);
  print(t.temperature);

  t.set(15);
  print(t.temperature);
}