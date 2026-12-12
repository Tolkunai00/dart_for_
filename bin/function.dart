// void myfunction(String name) {
//   print('Hello, $name! My function is useful');
// }
// void main() {
//   myfunction('Tolkunai');
// }

// void main() {
//   myfunction();
// }

// Future<void> myfunction() async{
//   print('Подождите 5 секунды, чтобы увидеть приветствие');

//   await Future.delayed(Duration(seconds: 5));
//   print('Привет');

// }



Future<void> first() async {
  print('Первая функция');}

Future<void> second() async {
  print('Вторая функция');}

Future<void> main() async {
  await first();
  await second();
}