import 'package:flutter_secure_storage/flutter_secure_storage.dart';

FlutterSecureStorage storage = const FlutterSecureStorage();

class AccessToken {
  static getToken() async {
    String? token = await storage.read(key: 'accessToken');
    return '$token';
  }
}

class WriteToken {
  static writeToken(String? jwt) async {
    await storage.write(key: 'token', value: jwt);
  }
}

class WriteToStorage {
  static write(String key, dynamic value) async {
    await storage.write(key: key, value: value);
  }
}

class DeleteExistingData {
  static delete() async {
    await storage.deleteAll();
  }
}

class ReadfromStorage {
  static read(String key) async {
    String? value = await storage.read(key: key);
    return value;
  }
}

class DeletefromStorage {
  static delete(String key) async {
    await storage.delete(key: key);
  }
}
