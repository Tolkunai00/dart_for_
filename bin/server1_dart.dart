import 'dart:convert';
import 'dart:io';

void main() async  {
  Map<String, String> box = {};

  final server = await HttpServer.bind('127.0.0.1', 8040);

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
      box[path] = data;
    }
    await request.response.close();
  }
}