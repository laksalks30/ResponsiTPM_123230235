import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

class FavoriteStorage {
  static const String _boxName = 'favorites';

  static Box get _box => Hive.box(_boxName);

  static ValueListenable<Box> listenable() => _box.listenable();

  static bool isFavorite(String id) => _box.containsKey(id);

  static void toggle(Map<String, dynamic> meal) {
    final id = meal['id']?.toString() ?? '';
    if (id.isEmpty) {
      return;
    }
    if (_box.containsKey(id)) {
      _box.delete(id);
    } else {
      _box.put(id, meal);
    }
  }

  static void remove(String id) {
    _box.delete(id);
  }

  static List<Map<String, dynamic>> all() {
    return _box.values
        .map((entry) => Map<String, dynamic>.from(entry as Map))
        .toList();
  }
}
