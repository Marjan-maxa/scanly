
import '../entities/datasources.dart';


abstract class HistoryRepository {
  Future<List<ScanHistoryItem>> getHistory();

  Future<void> saveHistory(ScanHistoryItem item);

  Future<void> deleteHistory(ScanHistoryItem item);

  Future<void> clearHistory();
}
