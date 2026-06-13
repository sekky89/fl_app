import 'package:fl_app/providers/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeStateProvider);
    return Scaffold(
      body: Stack(
        children: [
          Center(child: Text('Home Screen')),
          Positioned(
            bottom: 20,
            left: 20,
            child: Text('Counter: ${state.counter}'),
          ),
          Positioned(
            bottom: 20,
            right: 20,
            child: ElevatedButton(
              onPressed: () {
                ref.read(homeStateProvider.notifier).increment();
              },
              child: const Text('Increment Counter'),
            ),
          ),
        ],
      ),
    );
  }
}
