import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/scanned_code.dart';

class ScanResultSheet extends StatelessWidget {
  final ScannedCode scannedCode;
  final VoidCallback onScanAgain;

  const ScanResultSheet({
    super.key,
    required this.scannedCode,
    required this.onScanAgain,
  });

  Future<void> _copyResult(BuildContext context) async {
    await Clipboard.setData(
      ClipboardData(text: scannedCode.value),
    );

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copied to clipboard')),
    );
  }

  Future<void> _openUrl(BuildContext context) async {
    final cleanedValue = scannedCode.value.trim();

    final url = cleanedValue.startsWith('www.')
        ? 'https://$cleanedValue'
        : cleanedValue;

    final uri = Uri.tryParse(url);

    if (uri == null) return;

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textSecondary,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Scan Successful!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              scannedCode.displayType,
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 18),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(16),
              ),
              child: SelectableText(
                scannedCode.value,
                style: const TextStyle(fontSize: 14),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _copyResult(context),
                    icon: const Icon(Icons.copy_rounded),
                    label: const Text('Copy'),
                  ),
                ),

                if (scannedCode.isUrl) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _openUrl(context),
                      icon: const Icon(Icons.open_in_new_rounded),
                      label: const Text('Open URL'),
                    ),
                  ),
                ],
              ],
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onScanAgain,
                child: const Text('Scan Again'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}