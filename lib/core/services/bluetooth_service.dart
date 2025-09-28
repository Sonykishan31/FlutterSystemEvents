import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'dart:async';


enum BluetoothStateType { on, off }


abstract class BluetoothService {
  Stream<BluetoothStateType> get onStateChanged;
}


class BluetoothServiceImpl implements BluetoothService {
  @override
  Stream<BluetoothStateType> get onStateChanged =>
      FlutterBluePlus.adapterState.map((adapterState) {
        if (adapterState == BluetoothAdapterState.on) return BluetoothStateType.on;
        return BluetoothStateType.off;
      });
}