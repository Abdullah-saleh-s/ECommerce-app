import 'dart:io';
import 'dart:convert';
import 'package:path_provider/path_provider.dart';

class StorageService {
  static Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  // get the required file
  static Future<File> _getLocalFile(String fileName) async {
    final path = await _localPath;
    return File('$path/$fileName.json');
  }

  // write to json file (svaing data)
  static Future<void> saveData(String fileName, dynamic data) async {
    final file = await _getLocalFile(fileName);
    await file.writeAsString(json.encode(data));
  }

  // read from json (read data)
  static Future<dynamic> loadData(String fileName) async {
    try {
      final file = await _getLocalFile(fileName);
      if (!await file.exists()) return null;
      final contents = await file.readAsString();
      return json.decode(contents);
    } catch (e) {
      return null;
    }
  }
}
