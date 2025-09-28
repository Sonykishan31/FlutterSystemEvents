import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/system_events/bloc/system_bloc.dart';
import 'features/system_events/bloc/system_event.dart';
import 'features/system_events/presentation/system_listener.dart';
import 'injector.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SystemBloc>(
          create: (_) => sl<SystemBloc>()..add(SystemStarted()),
        ),
      ],
      child: MaterialApp(
        title: 'System Events Demo',
        home: const SystemListenerScreen(),
      ),
    );
  }
}
