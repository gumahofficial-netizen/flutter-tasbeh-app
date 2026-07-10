import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/tasbeh_model.dart';

class TasbehProvider extends ChangeNotifier {
  List<TasbehModel> _tasbehs = [];
  late SharedPreferences _prefs;
  bool _isInitialized = false;

  List<TasbehModel> get tasbehs => _tasbehs;
  bool get isInitialized => _isInitialized;

  // Default tasbeh names with their target counts
  static const List<Map<String, dynamic>> defaultTasbehs = [
    {'name': 'Subhanallah', 'target': 33},
    {'name': 'Alhamdulillah', 'target': 33},
    {'name': 'Allahu Akbar', 'target': 34},
    {'name': 'La ilaha illallah', 'target': 0},
    {'name': 'Custom', 'target': 0},
  ];

  Future<void> initialize() async {
    if (_isInitialized) return;
    
    _prefs = await SharedPreferences.getInstance();
    await _loadTasbehs();
    
    // If no data, create default tasbehs
    if (_tasbehs.isEmpty) {
      for (int i = 0; i < defaultTasbehs.length; i++) {
        _tasbehs.add(
          TasbehModel(
            id: i,
            name: defaultTasbehs[i]['name'],
            targetCount: defaultTasbehs[i]['target'],
          ),
        );
      }
      await _saveTasbehs();
    }
    
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> _saveTasbehs() async {
    final jsonList = _tasbehs.map((t) => t.toJson()).toList();
    await _prefs.setString('tasbehs', jsonEncode(jsonList));
  }

  Future<void> _loadTasbehs() async {
    final jsonString = _prefs.getString('tasbehs');
    if (jsonString != null) {
      final jsonList = jsonDecode(jsonString) as List;
      _tasbehs = jsonList
          .map((json) => TasbehModel.fromJson(json as Map<String, dynamic>))
          .toList();
    }
  }

  void incrementCount(int index) {
    if (index >= 0 && index < _tasbehs.length) {
      _tasbehs[index].count++;
      _tasbehs[index].lastModified = DateTime.now();
      notifyListeners();
      _saveTasbehs();
    }
  }

  void decrementCount(int index) {
    if (index >= 0 && index < _tasbehs.length && _tasbehs[index].count > 0) {
      _tasbehs[index].count--;
      _tasbehs[index].lastModified = DateTime.now();
      notifyListeners();
      _saveTasbehs();
    }
  }

  void resetCount(int index) {
    if (index >= 0 && index < _tasbehs.length) {
      _tasbehs[index].count = 0;
      _tasbehs[index].lastModified = DateTime.now();
      notifyListeners();
      _saveTasbehs();
    }
  }

  void resetAll() {
    for (var tasbeh in _tasbehs) {
      tasbeh.count = 0;
      tasbeh.lastModified = DateTime.now();
    }
    notifyListeners();
    _saveTasbehs();
  }

  void updateTasbeh(int index, String name, int targetCount) {
    if (index >= 0 && index < _tasbehs.length) {
      _tasbehs[index] = _tasbehs[index].copyWith(
        name: name,
        targetCount: targetCount,
        lastModified: DateTime.now(),
      );
      notifyListeners();
      _saveTasbehs();
    }
  }

  void addTasbeh(String name, int targetCount) {
    final newId = _tasbehs.isEmpty ? 0 : _tasbehs.last.id + 1;
    _tasbehs.add(
      TasbehModel(
        id: newId,
        name: name,
        targetCount: targetCount,
      ),
    );
    notifyListeners();
    _saveTasbehs();
  }

  void removeTasbeh(int index) {
    if (index >= 0 && index < _tasbehs.length) {
      _tasbehs.removeAt(index);
      notifyListeners();
      _saveTasbehs();
    }
  }

  bool isTargetReached(int index) {
    if (index < 0 || index >= _tasbehs.length) return false;
    if (_tasbehs[index].targetCount == 0) return false;
    return _tasbehs[index].count >= _tasbehs[index].targetCount;
  }
}