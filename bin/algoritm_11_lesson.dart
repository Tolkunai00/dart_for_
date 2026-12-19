void main() {
  List<String> stack = [];

  // Открываем страницы
  stack.add('Google');
  stack.add('YouTube');
  stack.add('GitHub');
  stack.add('Instagram');

  print('История браузера: $stack');
  print('Текущая страница: ${stack.last}');

  // Три нажатия кнопки «Назад»
  for (int i = 0; i < 3; i++) {
    if (stack.length > 1) {
      stack.removeLast();
      print('Назад: ${stack.last}');
    }
  }

  print('Оставшаяся страница: ${stack.last}');
}