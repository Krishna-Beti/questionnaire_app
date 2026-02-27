import 'package:shared_preferences/shared_preferences.dart';

class PrefUtils {
  static final PrefUtils _instance = PrefUtils._internal();

  factory PrefUtils() {
    return _instance;
  }

  PrefUtils._internal();

  SharedPreferences? _prefs;
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  String getString(String key) {
    return _prefs?.getString(key) ?? "";
  }

  Future<bool> setString(String key, String value) {
    return _prefs?.setString(key, value) ?? Future.value(false);
  }

  int getInt(String key) {
    return _prefs?.getInt(key) ?? 0;
  }

  Future<bool> setInt(String key, int value) {
    return _prefs?.setInt(key, value) ?? Future.value(false);
  }

  bool getBool(String key) {
    return _prefs?.getBool(key) ?? false;
  }

  Future<bool> setBool(String key, bool value) {
    return _prefs?.setBool(key, value) ?? Future.value(false);
  }

  /// Keys
  static const String onBoardingShown = "onBoardingShown";
  static const String authToken = "authToken";
  static const String userId = "userId";
  static const String refreshToken = "refreshToken";
  static const String isUserLoggedIn = "isUserLoggedIn";
  static const String userMobileNo = "userMobileNo";


  int getUserId() => getInt(userId);
  saveUserId(int id) => _prefs?.setInt(userId, id);

  bool getIsUserLoggedIn() => getBool(isUserLoggedIn);
  saveIsUserLoggedIn(bool value) => _prefs?.setBool(isUserLoggedIn, value);

  String getUserMobileNo() => getString(userMobileNo);
  saveUserMobileNo(String value) => _prefs?.setString(userMobileNo, value);

}