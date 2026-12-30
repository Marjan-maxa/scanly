class ScannedCode {
  final String value;
  final DateTime scannedAt;

  const ScannedCode({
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
        (uri.scheme.toLowerCase() == 'https' ||
            uri.scheme.toLowerCase() == 'http') &&
        uri.host.contains('.') &&
        uri.host.isNotEmpty;
  }

  String get displayType {
    if (isUrl) return 'Website';
    return 'Text';
  }
}