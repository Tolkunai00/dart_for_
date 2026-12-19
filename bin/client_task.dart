import 'dart:convert';
import 'dart:io';

Future<void> main(List<String> args) async {
  if (args.length < 2) {
    print('Укажи метод и маршрут');
    return;
  }

  String method = args[0].toUpperCase();
  String path = args[1];

  final client = HttpClient();
  final url = Uri.parse('http://127.0.0.1:8080$path');

  if (method == 'GET') {
    final request = await client.getUrl(url);

    final response = await request.close();
    final body = await utf8.decoder.bind(response).join();

    print(body);

  } else if (method == 'POST') {
    if (args.length < 3) {
      print('Укажи данные для отправки');
      client.close();
      return;
    }

    String data = args.sublist(2).join(' ');
    final request = await client.postUrl(url);
    request.add(utf8.encode(data));

    final response = await request.close();
    final body = await utf8.decoder.bind(response).join();

    print(body);
  } else {
    print('Неизвестный HTTP-метод');
  }
  client.close();
}