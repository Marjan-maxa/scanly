
import '../entities/datasources.dart';
import '../repositories/history_repository.dart';

class SaveHistory {
  final HistoryRepository repository;

  const SaveHistory(this.repository);

  Future<void> call(ScanHistoryItem item) {
    return repository.saveHistory(item);
  }
}
