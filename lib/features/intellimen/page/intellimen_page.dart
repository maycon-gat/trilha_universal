import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class IntellimenPage extends StatelessWidget {
  const IntellimenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        context.go('/');
      },
      child: const Scaffold(
        body: Center(child: Text('Intellimen', style: TextStyle(fontSize: 24))),
      ),
    );
  }
}
