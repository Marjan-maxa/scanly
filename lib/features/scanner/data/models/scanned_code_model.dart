
import '../../domain/entities/scanned_code.dart';

class ScannedCodeModel extends ScannedCode {
  const ScannedCodeModel({
    required super.value,
    required super.scannedAt,
  });

  factory ScannedCodeModel.fromRaw(String rawValue) {
    return ScannedCodeModel(
      value: rawValue,
      scannedAt: DateTime.now(),
    );
  }

  ScannedCode toEntity() {
    return ScannedCode(
      value: value,
      scannedAt: scannedAt,
    );
  }
}
