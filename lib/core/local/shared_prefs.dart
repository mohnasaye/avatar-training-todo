import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  final SharedPreferences prefs;

  SharedPrefs(this.prefs);

  void setToken(String token) async {
    prefs.setString("token", token);
  }

  Future<String> getToken() async {
    return prefs.getString("token") ?? "";
  }
}
