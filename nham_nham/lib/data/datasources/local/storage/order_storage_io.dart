import 'dart:io';

import 'package:path_provider/path_provider.dart';

class OrderStorage {
  final String fileName;

  const OrderStorage(this.fileName);

  Future<File> _file() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$fileName');
  }

  /// Returns the saved content, or null when nothing has been saved yet.
  Future<String?> read() async {
    final file = await _file();
    return await file.exists() ? file.readAsString() : null;
  }

  Future<void> write(String content) async {
    final file = await _file();
    await file.writeAsString(content);
  }
}
