import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/services/user_prefs_service.dart';

class GodllywoodPage extends StatelessWidget {
  const GodllywoodPage({super.key});

  @override
  Widget build(BuildContext context) {
    final prefs = UserPrefsService();

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Godllywood', style: TextStyle(fontSize: 24)),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Progresso salvo!')),
                );
                await prefs.saveCurrentStep(2);
              },
              child: const Text('Salvar Progresso'),
            ),

            ElevatedButton(
              onPressed: () async {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Passos 2 e 3 resetados!')),
                );
                await prefs.resetStepsFrom(1);
              },
              child: const Text('Resetar Progresso'),
            ),

            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Voltar para Home'),
            ),
          ],
        ),
      ),
    );
  }
}
