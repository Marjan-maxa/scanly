
import '../repositories/history_repository.dart';

class ClearHistory {
  final HistoryRepository repository;

  const ClearHistory(this.repository);

  Future<void> call() {
    return repository.clearHistory();
  }
}
