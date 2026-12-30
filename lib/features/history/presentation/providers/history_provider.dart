
import 'package:flutter/foundation.dart';

import '../../domain/entities/datasources.dart';
import '../../domain/usecases/get_history.dart';
import '../../domain/usecases/delete_history.dart';
import '../../domain/usecases/clear_history.dart';

class HistoryProvider extends ChangeNotifier {
  final GetHistory getHistory;
  final DeleteHistory deleteHistory;
  final ClearHistory clearHistory;

  HistoryProvider({
    required this.getHistory,
    required this.deleteHistory,
    required this.clearHistory,
  });

  List<ScanHistoryItem> _history = [];
  bool _isLoading = false;

  List<ScanHistoryItem> get history => _history;
  bool get isLoading => _isLoading;

  Future<void> loadHistory() async {
    _isLoading = true;
    notifyListeners();

    try {
      _history = await getHistory();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> removeHistory(ScanHistoryItem item) async {
    await deleteHistory(item);

    _history = _history.where((historyItem) {
      return !(historyItem.value == item.value &&
          historyItem.scannedAt == item.scannedAt);
    }).toList();

    notifyListeners();
  }

  Future<void> removeAllHistory() async {
    await clearHistory();

    _history = [];
    notifyListeners();
  }
}
