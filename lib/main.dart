import 'package:flutter/material.dart';
import 'package:flutter_bloc_system_events/app.dart';

import 'injector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const App());
}
