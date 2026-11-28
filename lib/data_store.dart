import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class BridalStore {
  BridalStore._();
  static final BridalStore instance = BridalStore._();
  static const _keys = ['stock', 'bookings', 'clients', 'transactions'];
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    for (final key in _keys) {
      if (!_prefs.containsKey(key)) await _prefs.setString(key, '[]');
    }
  }

  List<Map<String, dynamic>> all(String key) {
    final decoded = jsonDecode(_prefs.getString(key) ?? '[]') as List<dynamic>;
    return decoded.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  Future<void> saveAll(String key, List<Map<String, dynamic>> rows) async {
    await _prefs.setString(key, jsonEncode(rows));
  }

  Future<void> add(String key, Map<String, dynamic> row) async {
    final rows = all(key);
    rows.insert(0, {...row, 'id': DateTime.now().microsecondsSinceEpoch.toString()});
    await saveAll(key, rows);
  }

  Future<void> update(String key, Map<String, dynamic> row) async {
    final rows = all(key);
    final index = rows.indexWhere((e) => e['id'] == row['id']);
    if (index >= 0) { rows[index] = row; await saveAll(key, rows); }
  }

  Future<void> remove(String key, String id) async {
    final rows = all(key)..removeWhere((e) => e['id'] == id);
    await saveAll(key, rows);
  }

  Future<void> replaceAll(Map<String, dynamic> backup) async {
    for (final key in _keys) {
      final value = backup[key];
      if (value is List) {
        await saveAll(key, value.map((e) => Map<String, dynamic>.from(e as Map)).toList());
      }
    }
  }

  Map<String, dynamic> backup() => {
    'format': 'house_of_bridal_backup_v1',
    'createdAt': DateTime.now().toIso8601String(),
    for (final key in _keys) key: all(key),
  };

  double number(dynamic value) => double.tryParse('value?.toString() ?? '0'') ?? 0;
}