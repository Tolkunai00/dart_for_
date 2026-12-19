import 'dart:io';
import 'dart:convert';

void main(List<String> arguments) async {
  if (arguments.length < 2) {
    print('Укажи метод(get/post) и /путь');
    return;
  }

  String method = arguments[0].toUpperCase();
  String path = arguments[1];

  final client = HttpClient();
  final url = Uri.parse('http://127.0.0.1:8040$path');

  if (method == 'GET') {
    final request = await client.getUrl(url);
    final response = await request.close();
    final body = await utf8.decoder.bind(response).join();
    print(body);
  } else if (method == 'POST') {
    if (arguments.length < 3) {
      print('Укажи данные, которые ты хочешь положить на сервер');
      client.close();
      return;
    }

    String data = arguments.sublist(2).join(' ');
    final request = await client.postUrl(url);

    request.add(utf8.encode(data));
    final response = await request.close();
    final body = await utf8.decoder.bind(response).join(' ');
    print('Server"s response: $body');
  } else {
    print('Unknown command');
  }
  client.close();
}