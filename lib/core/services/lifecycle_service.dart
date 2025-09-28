import 'dart:async';
import 'package:flutter/widgets.dart';


abstract class LifecycleService {
  Stream<AppLifecycleState> get onStateChanged;
}


class LifecycleServiceImpl with WidgetsBindingObserver implements LifecycleService {
  final StreamController<AppLifecycleState> _controller = StreamController.broadcast();


  LifecycleServiceImpl() {
    WidgetsBinding.instance.addObserver(this);
  }


  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _controller.add(state);
  }


  @override
  Stream<AppLifecycleState> get onStateChanged => _controller.stream;
}