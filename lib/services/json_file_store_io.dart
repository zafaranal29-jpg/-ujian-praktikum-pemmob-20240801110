import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Implementasi penyimpanan file JSON di perangkat (Android/iOS/desktop).
class JsonFileStore {
  const JsonFileStore({this.fileName = 'expenses.json'});

  final String fileName;

  Future<File> _resolveFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}${Platform.pathSeparator}$fileName');
  }

  Future<String?> read() async {
    try {
      final file = await _resolveFile();
      if (!await file.exists()) return null;
      return await file.readAsString();
    } catch (_) {
      return null;
    }
  }

  Future<void> write(String content) async {
    try {
      final file = await _resolveFile();
      await file.writeAsString(content, flush: true);
    } catch (_) {
      // Penyimpanan gagal (mis. izin) tidak boleh membuat aplikasi crash.
    }
  }
}
