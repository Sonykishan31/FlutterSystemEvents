import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc_system_events/core/services/bluetooth_service.dart';
import 'package:flutter_bloc_system_events/core/services/screen_service.dart';

abstract class SystemRepository {
  Stream<List<ConnectivityResult>> get connectivityStream;

  Future<List<ConnectivityResult>> checkConnectivity();

  Stream<BluetoothStateType> get bluetoothStream;

  Stream<ScreenEventType> get screenStream;

  Stream<AppLifecycleState> get lifecycleStream;
}
