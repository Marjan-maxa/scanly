
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Scanner
import '../../features/scanner/data/datasources/scanner_datasource.dart';
import '../../features/scanner/data/repositories/scanner_repository_impl.dart';
import '../../features/scanner/domain/repositories/scanner_repository.dart';
import '../../features/scanner/domain/usecases/scan_qr_code.dart';
import '../../features/scanner/presentation/providers/scanner_provider.dart';

// History
import '../../features/history/data/datasources/history_local_datasource.dart';
import '../../features/history/data/repositories/history_repository_impl.dart';
import '../../features/history/domain/repositories/history_repository.dart';
import '../../features/history/domain/usecases/get_history.dart';
import '../../features/history/domain/usecases/save_history.dart';
import '../../features/history/domain/usecases/delete_history.dart';
import '../../features/history/domain/usecases/clear_history.dart';
import '../../features/history/presentation/providers/history_provider.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // SharedPreferences
  final preferences = await SharedPreferences.getInstance();

  sl.registerLazySingleton<SharedPreferences>(
        () => preferences,
  );

  // Scanner Dependencies
  sl.registerFactory<ScannerDataSource>(
        () => ScannerDataSourceImpl(),
  );

  sl.registerLazySingleton<ScannerRepository>(
        () => ScannerRepositoryImpl(),
  );

  sl.registerLazySingleton<ScanQrCode>(
        () => ScanQrCode(sl<ScannerRepository>()),
  );

  sl.registerFactory<ScannerProvider>(
        () => ScannerProvider(
      scanQrCode: sl<ScanQrCode>(),
      dataSource: sl<ScannerDataSource>(), saveHistory: sl<SaveHistory>(),
    ),
  );

  // History Dependencies
  sl.registerLazySingleton<HistoryLocalDataSource>(
        () => HistoryLocalDataSourceImpl(
      sl<SharedPreferences>(),
    ),
  );

  sl.registerLazySingleton<HistoryRepository>(
        () => HistoryRepositoryImpl(
      sl<HistoryLocalDataSource>(),
    ),
  );

  sl.registerLazySingleton<GetHistory>(
        () => GetHistory(sl<HistoryRepository>()),
  );

  sl.registerLazySingleton<SaveHistory>(
        () => SaveHistory(sl<HistoryRepository>()),
  );

  sl.registerLazySingleton<DeleteHistory>(
        () => DeleteHistory(sl<HistoryRepository>()),
  );

  sl.registerLazySingleton<ClearHistory>(
        () => ClearHistory(sl<HistoryRepository>()),
  );

  sl.registerFactory<HistoryProvider>(
        () => HistoryProvider(
      getHistory: sl<GetHistory>(),
      deleteHistory: sl<DeleteHistory>(),
      clearHistory: sl<ClearHistory>(),
    ),
  );
}
