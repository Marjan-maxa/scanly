
import '../../domain/entities/datasources.dart';

class ScanHistoryModel extends ScanHistoryItem {
  const ScanHistoryModel({
    required super.value,
    required super.scannedAt,
  });

  factory ScanHistoryModel.fromEntity(
      ScanHistoryItem item,
      ) {
    return ScanHistoryModel(
      value: item.value,
      scannedAt: item.scannedAt,
    );
  }

  factory ScanHistoryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return ScanHistoryModel(
      value: json['value'] as String,
      scannedAt: DateTime.parse(
        json['scannedAt'] as String,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'value': value,
      'scannedAt': scannedAt.toIso8601String(),
    };
  }

  ScanHistoryItem toEntity() {
    return ScanHistoryItem(
      value: value,
      scannedAt: scannedAt,
    );
  }
}
