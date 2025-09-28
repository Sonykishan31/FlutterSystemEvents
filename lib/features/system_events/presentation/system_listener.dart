import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../bloc/system_bloc.dart';
import '../bloc/system_state.dart';

class SystemListenerScreen extends StatelessWidget {
  const SystemListenerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'System Events - Clean Arch',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.deepPurpleAccent,
        actions: [
          IconButton(
            onPressed: () {
              Fluttertoast.showToast(msg: "HOME");
            },
            icon: Icon(Icons.home),
          ),
        ],
      ),
      body: BlocBuilder<SystemBloc, SystemState>(
        builder: (context, state) {
          final message = state.message;
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.notifications, size: 64),
                  const SizedBox(height: 12),
                  Text(
                    'Last event:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(message, textAlign: TextAlign.center),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
