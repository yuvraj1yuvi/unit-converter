import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/unit_category.dart';

class HistoryProvider extends ChangeNotifier {
  static const String _historyKey = 'conversion_history';
  static const int _maxRecords = 50;
  List<ConversionRecord> _history = [];

  List<ConversionRecord> get history => _history;

  HistoryProvider() {
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_historyKey) ?? [];
    _history = jsonList
        .map((e) => ConversionRecord.fromJson(json.decode(e)))
        .toList();
    notifyListeners();
  }

  Future<void> addRecord(ConversionRecord record) async {
    _history.insert(0, record);
    if (_history.length > _maxRecords) {
      _history = _history.sublist(0, _maxRecords);
    }
    await _saveHistory();
    notifyListeners();
  }

  Future<void> clearHistory() async {
    _history.clear();
    await _saveHistory();
    notifyListeners();
  }

  Future<void> _saveHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList =
        _history.map((e) => json.encode(e.toJson())).toList();
    await prefs.setStringList(_historyKey, jsonList);
  }
}
