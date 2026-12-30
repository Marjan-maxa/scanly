
import '../../domain/entities/scanned_code.dart';
import '../../domain/repositories/scanner_repository.dart';
import '../models/scanned_code_model.dart';

class ScannerRepositoryImpl implements ScannerRepository {
  @override
  Future<ScannedCode> processRawCode(String rawValue) async {
    final model = ScannedCodeModel.fromRaw(rawValue.trim());

    return model.toEntity();
  }
}
