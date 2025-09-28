import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc_system_events/core/services/bluetooth_service.dart';
import 'package:flutter_bloc_system_events/core/services/screen_service.dart';


abstract class SystemEvent extends Equatable {
  @override
  List<Object?> get props => [];
}


class SystemStarted extends SystemEvent {}


class ConnectivityChangedEvent extends SystemEvent {
  final List<ConnectivityResult> result;
  ConnectivityChangedEvent(this.result);
  @override
  List<List<Object>?> get props => [result];
}


class BluetoothChangedEvent extends SystemEvent {
  final BluetoothStateType state;
  BluetoothChangedEvent(this.state);
  @override
  List<Object?> get props => [state];
}


class ScreenChangedEvent extends SystemEvent {
  final ScreenEventType type;
  ScreenChangedEvent(this.type);
  @override
  List<Object?> get props => [type];
}


class LifecycleChangedEvent extends SystemEvent {
  final AppLifecycleState state;
  LifecycleChangedEvent(this.state);
  @override
  List<Object?> get props => [state];
}