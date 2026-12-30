import 'package:flutter/material.dart';
import 'package:scanly/core/di/injection_container.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
   await initDependencies();
  runApp(const MyApp());
}