
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/scan_history_model.dart';

abstract class HistoryLocalDataSource {
  Future<List<ScanHistoryModel>> getHistory();

  Future<void> saveHistory(List<ScanHistoryModel> history);

  Future<void> clearHistory();
}

class HistoryLocalDataSourceImpl
    implements HistoryLocalDataSource {
  final SharedPreferences preferences;

  HistoryLocalDataSourceImpl(this.preferences);

  static const String historyKey = 'scan_history';

  @override
  Future<List<ScanHistoryModel>> getHistory() async {
    final historyJson = preferences.getString(historyKey);

    if (historyJson == null) return [];

    try {
      final List<dynamic> decodedData =
      jsonDecode(historyJson) as List<dynamic>;

      return decodedData.map((item) {
        return ScanHistoryModel.fromJson(
          item as Map<String, dynamic>,
        );
      }).toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> saveHistory(
      List<ScanHistoryModel> history,
      ) async {
    final encodedData = jsonEncode(
      history.map((item) => item.toJson()).toList(),
    );

    await preferences.setString(historyKey, encodedData);
  }

  @override
  Future<void> clearHistory() async {
    await preferences.remove(historyKey);
  }
}
