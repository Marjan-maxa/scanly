
import '../entities/scanned_code.dart';
import '../repositories/scanner_repository.dart';

class ScanQrCode {
  final ScannerRepository repository;

  const ScanQrCode(this.repository);

  Future<ScannedCode> call(String rawValue) {
    return repository.processRawCode(rawValue);
  }
}
