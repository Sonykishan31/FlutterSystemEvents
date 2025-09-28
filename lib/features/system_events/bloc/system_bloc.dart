import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/services/bluetooth_service.dart';
import '../../../core/services/screen_service.dart';
import 'system_event.dart';
import 'system_state.dart';
import '../domain/repositories/system_repository.dart';
import '../../../core/utils/toast.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class SystemBloc extends Bloc<SystemEvent, SystemState> {

  final SystemRepository repository;
  StreamSubscription? _connectivitySub;
  StreamSubscription? _bluetoothSub;
  StreamSubscription? _screenSub;
  StreamSubscription? _lifecycleSub;

  SystemBloc({required this.repository}) : super(const SystemState()) {
    on<SystemStarted>(_onStarted);
    on<ConnectivityChangedEvent>(_onConnectivityChanged);
    on<BluetoothChangedEvent>(_onBluetoothChanged);
    on<ScreenChangedEvent>(_onScreenChanged);
    on<LifecycleChangedEvent>(_onLifecycleChanged);
  }


  Future<void> _onStarted(SystemStarted event, Emitter<SystemState> emit) async {
    final initial = await repository.checkConnectivity();
    add(ConnectivityChangedEvent(initial));


    _connectivitySub = repository.connectivityStream.listen((result) {
      add(ConnectivityChangedEvent(result));
    });


    _bluetoothSub = repository.bluetoothStream.listen((state) {
      add(BluetoothChangedEvent(state));
    });


    _screenSub = repository.screenStream.listen((type) {
      add(ScreenChangedEvent(type));
    });


    _lifecycleSub = repository.lifecycleStream.listen((state) {
      add(LifecycleChangedEvent(state));
    });
  }


  void _onConnectivityChanged(ConnectivityChangedEvent event, Emitter<SystemState> emit) {
    final isConnected = event.result.first != ConnectivityResult.none;
    final baseMsg = isConnected ? 'Internet Connected' : 'Internet Disconnected';


    if (event.result.first == ConnectivityResult.wifi) {
      ToastUtil.show('Wi‑Fi Connected');
      emit(state.copyWith(message: 'Wi‑Fi Connected'));
      return;
    }


    if (event.result.first == ConnectivityResult.mobile) {
      ToastUtil.show('Mobile Data Connected');
      emit(state.copyWith(message: 'Mobile Data Connected'));
      return;
    }


    ToastUtil.show(baseMsg);
    emit(state.copyWith(message: baseMsg));
  }


  void _onBluetoothChanged(BluetoothChangedEvent event, Emitter<SystemState> emit) {
    final msg = event.state == BluetoothStateType.on ? 'Bluetooth On' : 'Bluetooth Off';
    ToastUtil.show(msg);
    emit(state.copyWith(message: msg));
  }


  void _onScreenChanged(ScreenChangedEvent event, Emitter<SystemState> emit) {
    final msg = event.type == ScreenEventType.on ? 'Screen On (Wake)' : 'Screen Off (Sleep)';
    ToastUtil.show(msg);
    emit(state.copyWith(message: msg));
  }


  void _onLifecycleChanged(LifecycleChangedEvent event, Emitter<SystemState> emit) {
    final msg = 'App lifecycle: ${event.state.toString().split('.').last}';
    ToastUtil.show(msg);
    emit(state.copyWith(message: msg));
  }


  @override
  Future<void> close() {
    _connectivitySub?.cancel();
    _bluetoothSub?.cancel();
    _screenSub?.cancel();
    _lifecycleSub?.cancel();
    return super.close();
  }
}