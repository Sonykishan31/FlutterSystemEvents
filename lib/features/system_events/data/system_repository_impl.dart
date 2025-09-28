import 'dart:ui';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc_system_events/core/services/bluetooth_service.dart';
import 'package:flutter_bloc_system_events/core/services/connectivity_service.dart';
import 'package:flutter_bloc_system_events/core/services/lifecycle_service.dart';
import 'package:flutter_bloc_system_events/core/services/screen_service.dart';

import '../domain/repositories/system_repository.dart';

class SystemRepositoryImpl implements SystemRepository {
  final ConnectivityService connectivityService;
  final BluetoothService bluetoothService;
  final ScreenService screenService;
  final LifecycleService lifecycleService;

  SystemRepositoryImpl({
    required this.connectivityService,
    required this.bluetoothService,
    required this.screenService,
    required this.lifecycleService,
  });

  @override
  Stream<List<ConnectivityResult>> get connectivityStream =>
      connectivityService.onConnectivityChanged;

  @override
  Future<List<ConnectivityResult>> checkConnectivity() =>
      connectivityService.checkConnectivity();

  @override
  Stream<BluetoothStateType> get bluetoothStream =>
      bluetoothService.onStateChanged;

  @override
  Stream<ScreenEventType> get screenStream => screenService.onScreenChange;

  @override
  Stream<AppLifecycleState> get lifecycleStream =>
      lifecycleService.onStateChanged;
}
