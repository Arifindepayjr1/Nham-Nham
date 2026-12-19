import 'package:web/web.dart' as web;

class OrderStorage {
  final String fileName;

  const OrderStorage(this.fileName);

  /// Returns the saved content, or null when nothing has been saved yet.
  Future<String?> read() async => web.window.localStorage.getItem(fileName);

  Future<void> write(String content) async =>
      web.window.localStorage.setItem(fileName, content);
}
