
import '../entities/datasources.dart';
import '../repositories/history_repository.dart';

class DeleteHistory {
  final HistoryRepository repository;

  const DeleteHistory(this.repository);

  Future<void> call(ScanHistoryItem item) {
    return repository.deleteHistory(item);
  }
}
