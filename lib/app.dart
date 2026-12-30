

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scanly/core/theme/app_theme.dart';
import 'package:scanly/features/scanner/presentation/providers/scanner_provider.dart';
import 'package:scanly/features/scanner/presentation/screens/scanner_screen.dart';

import 'core/di/injection_container.dart';
import 'features/history/presentation/providers/history_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=>sl<ScannerProvider>()),
        ChangeNotifierProvider(create: (_)=>sl<HistoryProvider>()),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Scanly",
        theme: AppTheme.dark,
        home: ScannerScreen(),
      ),
    );
  }
}
