import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GodllywoodPage extends StatelessWidget {
  const GodllywoodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        context.go('/');
      },
      child: const Scaffold(
        body: Center(child: Text('Godllywood', style: TextStyle(fontSize: 24))),
      ),
    );
  }
}
