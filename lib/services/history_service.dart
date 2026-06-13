import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryItem {
  final String claim;
  final String status;
  final int score;
  final DateTime timestamp;

  HistoryItem({
    required this.claim,
    required this.status,
    required this.score,
    required this.timestamp,
  });

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      claim: json['claim'] as String? ?? '',
      status: json['status'] as String? ?? 'Unverified',
      score: json['score'] as int? ?? 0,
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'claim': claim,
      'status': status,
      'score': score,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}

class HistoryService {
  static const String _keyHistory = 'veracity_search_history';
  static const int _maxHistoryLength = 20;

  /// Retrieves search history list from local disk
  Future<List<HistoryItem>> getHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String>? historyRaw = prefs.getStringList(_keyHistory);
      if (historyRaw == null) return [];

      return historyRaw
          .map(
            (item) =>
                HistoryItem.fromJson(jsonDecode(item) as Map<String, dynamic>),
          )
          .toList();
    } catch (_) {
      return [];
    }
  }

  /// Adds a new verification outcome to the local list
  Future<void> addHistoryItem(String claim, String status, int score) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final history = await getHistory();

      // Remove duplicates if the exact claim is searched again
      history.removeWhere(
        (item) => item.claim.trim().toLowerCase() == claim.trim().toLowerCase(),
      );

      // Insert at the beginning of the list
      history.insert(
        0,
        HistoryItem(
          claim: claim,
          status: status,
          score: score,
          timestamp: DateTime.now(),
        ),
      );

      // Truncate to keep the list lightweight
      if (history.length > _maxHistoryLength) {
        history.removeRange(_maxHistoryLength, history.length);
      }

      final List<String> encoded = history
          .map((item) => jsonEncode(item.toJson()))
          .toList();
      await prefs.setStringList(_keyHistory, encoded);
    } catch (_) {}
  }

  /// Clears all stored queries
  Future<void> clearHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_keyHistory);
    } catch (_) {}
  }
}
