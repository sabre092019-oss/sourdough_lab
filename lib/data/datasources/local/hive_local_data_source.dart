import 'package:hive_flutter/hive_flutter.dart';
import '../../../config/hive_config.dart';
import '../../../core/error/exception.dart';

abstract class LocalDataSourceInterface {
  Future<void> saveUser(String key, dynamic value);
  Future<dynamic> getUser(String key);
  Future<void> deleteUser(String key);
  Future<void> saveSetting(String key, dynamic value);
  Future<dynamic> getSetting(String key);
  Future<void> saveCache(String key, dynamic value);
  Future<dynamic> getCache(String key);
  Future<void> deleteCache(String key);
  Future<void> clearAll();
}

class HiveLocalDataSource implements LocalDataSourceInterface {
  @override
  Future<void> saveUser(String key, dynamic value) async {
    try {
      final box = HiveConfig.getUserBox();
      await box.put(key, value);
    } catch (e) {
      throw CacheException(
        message: 'Gagal menyimpan data pengguna',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<dynamic> getUser(String key) async {
    try {
      final box = HiveConfig.getUserBox();
      return box.get(key);
    } catch (e) {
      throw CacheException(
        message: 'Gagal mengambil data pengguna',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> deleteUser(String key) async {
    try {
      final box = HiveConfig.getUserBox();
      await box.delete(key);
    } catch (e) {
      throw CacheException(
        message: 'Gagal menghapus data pengguna',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> saveSetting(String key, dynamic value) async {
    try {
      final box = HiveConfig.getSettingsBox();
      await box.put(key, value);
    } catch (e) {
      throw CacheException(
        message: 'Gagal menyimpan pengaturan',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<dynamic> getSetting(String key) async {
    try {
      final box = HiveConfig.getSettingsBox();
      return box.get(key);
    } catch (e) {
      throw CacheException(
        message: 'Gagal mengambil pengaturan',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> saveCache(String key, dynamic value) async {
    try {
      final box = HiveConfig.getCacheBox();
      await box.put(key, value);
    } catch (e) {
      throw CacheException(
        message: 'Gagal menyimpan cache',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<dynamic> getCache(String key) async {
    try {
      final box = HiveConfig.getCacheBox();
      return box.get(key);
    } catch (e) {
      throw CacheException(
        message: 'Gagal mengambil cache',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> deleteCache(String key) async {
    try {
      final box = HiveConfig.getCacheBox();
      await box.delete(key);
    } catch (e) {
      throw CacheException(
        message: 'Gagal menghapus cache',
        originalException: e as Exception?,
      );
    }
  }

  @override
  Future<void> clearAll() async {
    try {
      await HiveConfig.clearAll();
    } catch (e) {
      throw CacheException(
        message: 'Gagal menghapus semua data',
        originalException: e as Exception?,
      );
    }
  }
}
