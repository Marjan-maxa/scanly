import 'package:flutter/foundation.dart';

import '../../../history/domain/entities/datasources.dart';
import '../../data/datasources/scanner_datasource.dart';
import '../../domain/entities/scanned_code.dart';
import '../../domain/usecases/scan_qr_code.dart';
import '../../../history/domain/usecases/save_history.dart';
class ScannerProvider extends ChangeNotifier {
  final ScanQrCode scanQrCode;
  final ScannerDataSource dataSource;
  final SaveHistory saveHistory;
  ScannerProvider({
    required this.scanQrCode,
    required this.dataSource,
    required this.saveHistory,
  });

  ScannedCode? _scannedCode;
  bool _isProcessing = false;
  String? _errorMessage;
  double _zoomScale = 0.0;

  ScannedCode? get scannedCode => _scannedCode;
  bool get isProcessing => _isProcessing;
  String? get errorMessage => _errorMessage;
  double get zoomScale => _zoomScale;

  Future<void> setZoomScale(double zoom) async {
    _zoomScale = zoom.clamp(0.0, 1.0);
    await dataSource.controller.setZoomScale(_zoomScale);
    notifyListeners();
  }

  Future<void> onCodeDetected(String rawValue) async {
    if (_isProcessing || _scannedCode != null) return;

    _isProcessing = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _scannedCode = await scanQrCode(rawValue);

      await saveHistory(
        ScanHistoryItem(
          value: _scannedCode!.value,
          scannedAt: _scannedCode!.scannedAt,
        ),
      );
    } catch (e) {
      _errorMessage = 'Unable to process QR code.';
      _scannedCode = null;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  Future<void> toggleTorch() async {
    await dataSource.controller.toggleTorch();
    notifyListeners();
  }

  Future<void> switchCamera() async {
    await dataSource.controller.switchCamera();
    notifyListeners();
  }

  void resetScan() {
    _scannedCode = null;
    _errorMessage = null;
    _isProcessing = false;
    notifyListeners();
  }

  @override
  void dispose() {
    dataSource.controller.dispose();
    super.dispose();
  }
}