import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';

class LocalStorageService {
  static late Box _cacheBox;
  static late SharedPreferences _prefs;
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized) return;
    
    try {
      // Initialize Hive
      await Hive.initFlutter();
      _cacheBox = await Hive.openBox('campus_connect_cache');
      
      // Initialize SharedPreferences
      _prefs = await SharedPreferences.getInstance();
      
      _initialized = true;
      debugPrint('LocalStorageService initialized successfully');
    } catch (e) {
      debugPrint('LocalStorageService initialization failed: $e');
      _initialized = false;
    }
  }

  // Cache operations
  static Future<void> saveToCache(String key, dynamic value) async {
    if (!_initialized) return;
    await _cacheBox.put(key, value);
  }

  static dynamic getFromCache(String key) {
    if (!_initialized) return null;
    return _cacheBox.get(key);
  }

  static Future<void> removeFromCache(String key) async {
    if (!_initialized) return;
    await _cacheBox.delete(key);
  }

  static Future<void> clearCache() async {
    if (!_initialized) return;
    await _cacheBox.clear();
  }

  // Preferences operations
  static Future<void> setString(String key, String value) async {
    if (!_initialized) return;
    await _prefs.setString(key, value);
  }

  static String? getString(String key) {
    if (!_initialized) return null;
    return _prefs.getString(key);
  }

  static Future<void> setBool(String key, bool value) async {
    if (!_initialized) return;
    await _prefs.setBool(key, value);
  }

  static bool? getBool(String key) {
    if (!_initialized) return null;
    return _prefs.getBool(key);
  }

  static Future<void> remove(String key) async {
    if (!_initialized) return;
    await _prefs.remove(key);
  }

  static Future<void> clear() async {
    if (!_initialized) return;
    await _prefs.clear();
  }

  // Auth state persistence
  static Future<void> saveAuthState(String uid, String email) async {
    await setString('auth_uid', uid);
    await setString('auth_email', email);
    await setBool('is_logged_in', true);
  }

  static Future<void> clearAuthState() async {
    await remove('auth_uid');
    await remove('auth_email');
    await setBool('is_logged_in', false);
  }

  static bool isLoggedIn() {
    return getBool('is_logged_in') ?? false;
  }

  static String? getAuthUid() {
    return getString('auth_uid');
  }

  static String? getAuthEmail() {
    return getString('auth_email');
  }
}
