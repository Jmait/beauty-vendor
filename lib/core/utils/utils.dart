import 'package:shared_preferences/shared_preferences.dart';

void writetoSharePrefernce(String key, String value) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString(key, value);
}

Future<String?> getPrefString(String key) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? v = prefs.getString(key);
  return v;
}
