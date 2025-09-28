import 'package:get_it/get_it.dart';

import 'core/services/bluetooth_service.dart';
import 'core/services/connectivity_service.dart';
import 'core/services/lifecycle_service.dart';
import 'core/services/screen_service.dart';
import 'features/system_events/bloc/system_bloc.dart';
import 'features/system_events/data/system_repository_impl.dart';
import 'features/system_events/domain/repositories/system_repository.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  // Services
  sl.registerLazySingleton<ConnectivityService>(
    () => ConnectivityServiceImpl(),
  );
  sl.registerLazySingleton<BluetoothService>(() => BluetoothServiceImpl());
  sl.registerLazySingleton<ScreenService>(() => ScreenServiceImpl());
  sl.registerLazySingleton<LifecycleService>(() => LifecycleServiceImpl());

  // Repository
  sl.registerLazySingleton<SystemRepository>(
    () => SystemRepositoryImpl(
      connectivityService: sl(),
      bluetoothService: sl(),
      screenService: sl(),
      lifecycleService: sl(),
    ),
  );

  // Bloc
  sl.registerFactory(() => SystemBloc(repository: sl()));
}
