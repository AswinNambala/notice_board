import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

abstract interface class NoticeLocalStorage {
  Future<Map<String, bool>> loadReadOverrides();

  Future<void> saveReadOverride(String id, bool isRead);

  Future<void> saveReadOverrides(Map<String, bool> overrides);
}

class SharedPrefsNoticeLocalStorage implements NoticeLocalStorage {
  SharedPrefsNoticeLocalStorage(this._prefs);

  static const String _storageKey = 'notice_read_overrides_v1';

  final SharedPreferences _prefs;

  @override
  Future<Map<String, bool>> loadReadOverrides() async {
    final raw = _prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return {};
    }
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((key, value) => MapEntry(key, value == true));
    } catch (_) {
      return {};
    }
  }

  @override
  Future<void> saveReadOverride(String id, bool isRead) async {
    final current = await loadReadOverrides();
    current[id] = isRead;
    await _prefs.setString(_storageKey, jsonEncode(current));
  }

  @override
  Future<void> saveReadOverrides(Map<String, bool> overrides) async {
    final current = await loadReadOverrides();
    current.addAll(overrides);
    await _prefs.setString(_storageKey, jsonEncode(current));
  }
}
