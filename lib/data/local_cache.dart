import 'dart:convert';

import 'package:my_project/domain/device.dart';
import 'package:my_project/domain/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalCache {
  static const _userKey = 'cached_user';
  static const _devicesKey = 'cached_devices';

  Future<User?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final text = prefs.getString(_userKey);
    if (text == null) {
      return null;
    }
    return User.fromJson(jsonDecode(text) as Map<String, dynamic>);
  }

  Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user));
  }

  Future<List<Device>?> getDevices() async {
    final prefs = await SharedPreferences.getInstance();
    final text = prefs.getString(_devicesKey);
    if (text == null) {
      return null;
    }
    return devicesFromJson(jsonDecode(text));
  }

  Future<void> saveDevices(List<Device> devices) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_devicesKey, jsonEncode(devices));
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    await prefs.remove(_devicesKey);
  }
}
