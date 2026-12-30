
import '../entities/scanned_code.dart';

abstract class ScannerRepository {
  Future<ScannedCode> processRawCode(String rawValue);
}
