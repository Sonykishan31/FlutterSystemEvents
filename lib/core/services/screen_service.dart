import 'package:screen_state/screen_state.dart';
import 'dart:async';


enum ScreenEventType { on, off }


abstract class ScreenService {
  Stream<ScreenEventType> get onScreenChange;
}


class ScreenServiceImpl implements ScreenService {
  final Screen _screen = Screen();
  Stream<ScreenEventType> _mappedStream = const Stream.empty();


  ScreenServiceImpl() {
    _mappedStream = _screen.screenStateStream?.map((event) {
      if (event == ScreenStateEvent.SCREEN_ON) return ScreenEventType.on;
      return ScreenEventType.off;
    }) ?? const Stream.empty();
  }


  @override
  Stream<ScreenEventType> get onScreenChange => _mappedStream;
}