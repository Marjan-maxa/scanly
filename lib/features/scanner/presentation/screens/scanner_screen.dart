import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../history/presentation/screens/history_screen.dart';
import '../providers/scanner_provider.dart';
import '../widgets/scan_result_sheet.dart';
import '../widgets/scanner_overlay.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen>
    with TickerProviderStateMixin {
  ScannerProvider? _scannerProvider;
  bool _isResultSheetOpen = false;
  bool _showSuccess = false;
  double _baseZoomScale = 0.0;

  // Screen khulle ekbar chole
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..forward();

  // Scan line ar glow er jonno, barbar chole
  late final AnimationController _sweep = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..repeat(reverse: true);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final provider = context.read<ScannerProvider>();

    if (_scannerProvider != provider) {
      _scannerProvider?.removeListener(_handleScannerUpdate);
      _scannerProvider = provider;
      _scannerProvider!.addListener(_handleScannerUpdate);
    }
  }

  void _handleScannerUpdate() {
    final scannedCode = _scannerProvider?.scannedCode;

    if (scannedCode == null || _isResultSheetOpen || !mounted) {
      return;
    }

    _isResultSheetOpen = true;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      HapticFeedback.mediumImpact();
      _sweep.stop();
      setState(() => _showSuccess = true);

      // Success animation dekhar somoy
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return;

      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (sheetContext) {
          return ScanResultSheet(
            scannedCode: scannedCode,
            onScanAgain: () => Navigator.pop(sheetContext),
          );
        },
      );

      if (!mounted) return;
      setState(() => _showSuccess = false);
      _sweep.repeat(reverse: true);
      _isResultSheetOpen = false;
      // Sheet jevabei bondho hok, abar scan kora jabe
      _scannerProvider?.resetScan();
    });
  }

  void _openHistory() {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HistoryScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween(
                begin: const Offset(0.15, 0),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  // Ekta por ekta element ashbe
  Widget _reveal(double start, Widget child) {
    final animation = CurvedAnimation(
      parent: _intro,
      curve: Interval(start, start + 0.5, curve: Curves.easeOutCubic),
    );
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween(
          begin: const Offset(0, 0.15),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }

  @override
  void dispose() {
    _scannerProvider?.removeListener(_handleScannerUpdate);
    _intro.dispose();
    _sweep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scannerProvider = context.watch<ScannerProvider>();
    final reduceMotion = MediaQuery.of(context).disableAnimations;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              _reveal(
                0.0,
                Row(
                  children: [
                    const Icon(
                      Icons.qr_code_scanner_rounded,
                      color: AppColors.primaryLight,
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Scanly',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Scan smarter. Live simpler.',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _openHistory,
                      icon: const Icon(
                        Icons.history_rounded,
                        color: AppColors.textPrimary,
                        size: 26,
                      ),
                      tooltip: 'Scan History',
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.surface,
                        fixedSize: const Size(48, 48),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              _reveal(
                0.15,
                const Column(
                  children: [
                    Text(
                      'Scan QR Code',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Place a QR code inside the frame',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: Center(
                  child: ScaleTransition(
                    scale: Tween(begin: 0.85, end: 1.0).animate(
                      CurvedAnimation(
                        parent: _intro,
                        curve: const Interval(0.2, 1, curve: Curves.easeOutBack),
                      ),
                    ),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: _buildScanner(scannerProvider, reduceMotion),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              _reveal(
                0.45,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _ControlButton(
                      icon: Icons.flashlight_on_rounded,
                      label: 'Flash',
                      onTap: scannerProvider.toggleTorch,
                    ),
                    _ControlButton(
                      icon: Icons.zoom_out_rounded,
                      label: 'Zoom -',
                      onTap: () {
                        final current = scannerProvider.zoomScale;
                        scannerProvider.setZoomScale(current - 0.25);
                      },
                    ),
                    _ControlButton(
                      icon: Icons.zoom_in_rounded,
                      label: 'Zoom +',
                      onTap: () {
                        final current = scannerProvider.zoomScale;
                        scannerProvider.setZoomScale(current + 0.25);
                      },
                    ),
                    _ControlButton(
                      icon: Icons.cameraswitch_rounded,
                      label: 'Switch',
                      spin: true,
                      onTap: scannerProvider.switchCamera,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScanner(ScannerProvider provider, bool reduceMotion) {
    return AnimatedBuilder(
      animation: _sweep,
      // Camera ekbar build hoy, protiti frame e na
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            GestureDetector(
              onScaleStart: (_) => _baseZoomScale = provider.zoomScale,
              onScaleUpdate: (details) {
                final newZoom =
                    (_baseZoomScale + (details.scale - 1.0) * 0.5).clamp(0.0, 1.0);
                provider.setZoomScale(newZoom);
              },
              child: MobileScanner(
                controller: provider.dataSource.controller,
                onDetect: (capture) {
                  final value = capture.barcodes.firstOrNull?.rawValue;
                  if (value != null) provider.onCodeDetected(value);
                },
              ),
            ),
            ScannerOverlay(),
          ],
        ),
      ),
      builder: (context, camera) {
        final t = Curves.easeInOut.transform(_sweep.value);

        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryLight.withValues(
                  alpha: reduceMotion ? 0.25 : 0.15 + 0.25 * t,
                ),
                blurRadius: 32,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              camera!,
              if (!_showSuccess && !reduceMotion)
                IgnorePointer(
                  child: Align(
                    alignment: Alignment(0, -0.8 + 1.6 * t),
                    child: Container(
                      height: 3,
                      margin: const EdgeInsets.symmetric(horizontal: 28),
                      decoration: const BoxDecoration(
                        color: AppColors.primaryLight,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryLight,
                            blurRadius: 16,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              IgnorePointer(child: _buildSuccess()),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSuccess() {
    return AnimatedOpacity(
      opacity: _showSuccess ? 1 : 0,
      duration: const Duration(milliseconds: 200),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Center(
          child: AnimatedScale(
            scale: _showSuccess ? 1 : 0.3,
            duration: const Duration(milliseconds: 450),
            curve: Curves.elasticOut,
            child: const Icon(
              Icons.check_circle_rounded,
              color: AppColors.primaryLight,
              size: 96,
            ),
          ),
        ),
      ),
    );
  }
}

class _ControlButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool spin;

  const _ControlButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.spin = false,
  });

  @override
  State<_ControlButton> createState() => _ControlButtonState();
}

class _ControlButtonState extends State<_ControlButton> {
  bool _pressed = false;
  double _turns = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Listener(
          onPointerDown: (_) => setState(() => _pressed = true),
          onPointerUp: (_) => setState(() => _pressed = false),
          onPointerCancel: (_) => setState(() => _pressed = false),
          child: AnimatedScale(
            scale: _pressed ? 0.85 : 1,
            duration: const Duration(milliseconds: 120),
            child: IconButton(
              onPressed: () {
                HapticFeedback.lightImpact();
                if (widget.spin) setState(() => _turns += 0.5);
                widget.onTap();
              },
              tooltip: widget.label,
              icon: AnimatedRotation(
                turns: _turns,
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                child: Icon(widget.icon),
              ),
              color: AppColors.textPrimary,
              iconSize: 26,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.surface,
                fixedSize: const Size(56, 56),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          widget.label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}