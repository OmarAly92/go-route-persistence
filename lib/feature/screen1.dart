import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Screen1 extends StatelessWidget {
  const Screen1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Screen 1'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.go('/screen1'),
              child: const Text('Go to Screen 1'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/screen2'),
              child: const Text('Go to Screen 2'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/screen3'),
              child: const Text('Go to Screen 3'),
            ),
          ],
        ),
      ),
    );
  }
}
