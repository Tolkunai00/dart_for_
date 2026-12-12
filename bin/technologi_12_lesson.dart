class Lamp {
  bool isOn = false;

  void turnOn() {
    isOn = true;
  }

  void turnOff() {
    isOn = false;
  }

  void show() {
    print(isOn ? 'Лампа включена' : 'Лампа выключена');
  }
}

void main() {
  Lamp l = Lamp();

  l.turnOn();
  l.show();

  l.turnOff();
  l.show();
}