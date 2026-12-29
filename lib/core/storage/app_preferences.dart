import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Small settings kept on the device.
abstract interface class AppPreferences {
  String? read(String key);
  Future<void> write(String key, String value);
}

/// Overridden in `main` with [StoredPreferences]. The default forgets
/// everything on restart, which suits tests.
final appPreferencesProvider = Provider<AppPreferences>(
  (ref) => MemoryPreferences(),
);

class MemoryPreferences implements AppPreferences {
  final Map<String, String> _values = {};

  @override
  String? read(String key) => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;
}

class StoredPreferences implements AppPreferences {
  const StoredPreferences._(this._store);

  final SharedPreferencesWithCache _store;

  /// Falls back to memory if storage is blocked, so the app always starts.
  static Future<AppPreferences> open() async {
    try {
      return StoredPreferences._(
        await SharedPreferencesWithCache.create(
          cacheOptions: const SharedPreferencesWithCacheOptions(),
        ),
      );
    } on Object {
      return MemoryPreferences();
    }
  }

  @override
  String? read(String key) => _store.getString(key);

  @override
  Future<void> write(String key, String value) => _store.setString(key, value);
}
