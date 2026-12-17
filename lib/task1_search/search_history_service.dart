import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class SearchHistoryService {
  static const String _key = 'search_history_v1';
  static const int _maxItems = 10;

  final SharedPreferences _prefs;

  SearchHistoryService(this._prefs);

  List<String> getAll() {
    final raw = _prefs.getString(_key);
    if (raw == null) return <String>[];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return <String>[];
      return decoded.whereType<String>().toList();
    } catch (_) {
      return <String>[];
    }
  }

  Future<void> add(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;

    final history = getAll();
    history.remove(trimmed);
    history.insert(0, trimmed);
    if (history.length > _maxItems) {
      history.removeRange(_maxItems, history.length);
    }

    await _prefs.setString(_key, jsonEncode(history));
  }

  Future<void> remove(String query) async {
    final history = getAll();
    if (history.remove(query)) {
      await _prefs.setString(_key, jsonEncode(history));
    }
  }

  Future<void> clear() async {
    await _prefs.remove(_key);
  }
}