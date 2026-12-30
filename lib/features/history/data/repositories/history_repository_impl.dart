
import '../../domain/entities/datasources.dart';
import '../../domain/repositories/history_repository.dart';
import '../datasources/history_local_datasource.dart';
import '../models/scan_history_model.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  final HistoryLocalDataSource dataSource;

  HistoryRepositoryImpl(this.dataSource);

  @override
  Future<List<ScanHistoryItem>> getHistory() async {
    final history = await dataSource.getHistory();

    return history.map((item) => item.toEntity()).toList();
  }

  @override
  Future<void> saveHistory(ScanHistoryItem item) async {
    final history = await dataSource.getHistory();

    final newItem = ScanHistoryModel.fromEntity(item);

    history.removeWhere(
          (existingItem) =>
      existingItem.value == newItem.value &&
          existingItem.scannedAt == newItem.scannedAt,
    );

    history.insert(0, newItem);

    final latestHistory = history.take(10).toList();

    await dataSource.saveHistory(latestHistory);
  }

  @override
  Future<void> deleteHistory(ScanHistoryItem item) async {
    final history = await dataSource.getHistory();

    history.removeWhere(
          (existingItem) =>
      existingItem.value == item.value &&
          existingItem.scannedAt == item.scannedAt,
    );

    await dataSource.saveHistory(history);
  }

  @override
  Future<void> clearHistory() async {
    await dataSource.clearHistory();
  }
}
