
class ScanHistoryItem {
  final String value;
  final DateTime scannedAt;

  const ScanHistoryItem({
    required this.value,
    required this.scannedAt,
  });

  bool get isUrl {
    final cleanedValue = value.trim();

    final uri = Uri.tryParse(
      cleanedValue.startsWith('www.')
          ? 'https://$cleanedValue'
          : cleanedValue,
    );

    return uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.contains('.') &&
        uri.host.isNotEmpty;
  }

  String get displayType {
    return isUrl ? 'Website' : 'Text';
  }
}
