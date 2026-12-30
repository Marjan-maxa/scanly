
import '../entities/datasources.dart';
import '../repositories/history_repository.dart';

class GetHistory {
  final HistoryRepository repository;

  const GetHistory(this.repository);

  Future<List<ScanHistoryItem>> call() {
    return repository.getHistory();
  }
}
