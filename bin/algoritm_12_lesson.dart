class Lamp {
  bool isOn = false;

  void turnOn() {
    isOn = true;
  }

  void turnOff() {
    isOn = false;
  }

  void show() {
    if (isOn) {
      print('Лампа включена');
    } else {
      print('Лампа выключена');
    }
  }
}

void main() {
  Lamp lamp = Lamp();

  lamp.turnOn();
  lamp.show();

  lamp.turnOff();
  lamp.show();
}