import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressStorage {
  static const _keyNodeIds = 'visited_node_ids';
  static const _keyPhase = 'current_phase';
  static const _keyCompleted = 'completed';
  static const _keyChoices = 'selected_choices';

  static Future<void> save({
    required List<String> visitedNodeIds,
    required int currentPhaseIndex,
    required Map<String, String> selectedChoices,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_keyNodeIds, visitedNodeIds);
    await prefs.setInt(_keyPhase, currentPhaseIndex);
    await prefs.setString(_keyChoices, jsonEncode(selectedChoices));
  }

  static Future<void> markCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyCompleted, true);
  }

  static Future<({List<String> nodeIds, int phase, bool completed, Map<String, String> choices})> load() async {
    final prefs = await SharedPreferences.getInstance();
    final choicesJson = prefs.getString(_keyChoices);
    final choices = choicesJson != null
        ? Map<String, String>.from(jsonDecode(choicesJson) as Map)
        : <String, String>{};
    return (
      nodeIds: prefs.getStringList(_keyNodeIds) ?? [],
      phase: prefs.getInt(_keyPhase) ?? 0,
      completed: prefs.getBool(_keyCompleted) ?? false,
      choices: choices,
    );
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyNodeIds);
    await prefs.remove(_keyPhase);
    await prefs.remove(_keyCompleted);
    await prefs.remove(_keyChoices);
  }
}
