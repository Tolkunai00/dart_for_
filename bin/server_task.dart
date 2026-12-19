import 'dart:convert';
import 'dart:io';

void main() async {
  Map<String, String> box = {};

  final server = await HttpServer.bind('127.0.0.1', 8080);

  print('Server launched...');

  await for (final request in server) {
    String path = request.uri.path;
    String method = request.method;

    request.response.headers.contentType =
        ContentType('text', 'plain', charset: 'utf-8');

    if (method == 'GET' && box.containsKey(path)) {
      request.response.writeln(box[path]);

    } else if (method == 'POST') {
      final data = await utf8.decoder.bind(request).join();

      if (path == '/name') {
        box['/name'] = data;
      } else if (path == '/age') {
        box['/age'] = data;
      } else if (path == '/city') {
        box['/city'] = data;
      } else {
        box[path] = data;
      }

      print(box);
      request.response.writeln('Данные сохранены');
    }

    await request.response.close();
  }
}