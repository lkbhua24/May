import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/store_record.dart';
import '../models/trace_record.dart';
import '../models/trace_point.dart';
import '../../core/constants/app_constants.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();

  factory StorageService() {
    return _instance;
  }

  StorageService._internal();

  Box<StoreRecord>? _storeBox;
  Box<TraceRecord>? _traceBox;

  Future<void> init() async {
    await Hive.initFlutter();
    
    // Register Adapters
    Hive.registerAdapter(StoreRecordAdapter());
    Hive.registerAdapter(TraceRecordAdapter());
    Hive.registerAdapter(TracePointAdapter());

    _storeBox = await Hive.openBox<StoreRecord>(AppConstants.storeBox);
    _traceBox = await Hive.openBox<TraceRecord>(AppConstants.traceBox);
  }

  Box<StoreRecord> get storeBox {
    if (_storeBox == null) {
      throw Exception('StoreBox not initialized');
    }
    return _storeBox!;
  }

  Box<TraceRecord> get traceBox {
    if (_traceBox == null) {
      throw Exception('TraceBox not initialized');
    }
    return _traceBox!;
  }

  // Helper methods
  Future<void> saveStoreRecord(StoreRecord record) async {
    await storeBox.put(record.id, record);
  }

  Future<void> deleteStoreRecord(String id) async {
    await storeBox.delete(id);
  }

  List<StoreRecord> getAllStoreRecords() {
    return storeBox.values.toList();
  }

  ValueListenable<Box<StoreRecord>> listenToStoreRecords() {
    return storeBox.listenable();
  }
}
