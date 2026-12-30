
import 'package:mobile_scanner/mobile_scanner.dart';

abstract class ScannerDataSource {
  MobileScannerController get controller;
}

class ScannerDataSourceImpl implements ScannerDataSource {
  @override
  final MobileScannerController controller =
  MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    facing: CameraFacing.back,
    torchEnabled: false,
  );
}
