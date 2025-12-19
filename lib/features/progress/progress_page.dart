import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/services/user_prefs_service.dart';
import 'package:trilha_universal/features/home/widgets/menu_item.dart';

class ProgressPage extends StatelessWidget {
  final MenuItem menuItem;

  const ProgressPage({super.key, required this.menuItem});

  @override
  Widget build(BuildContext context) {
    final prefs = UserPrefsService();
    final index = menuItem.stepIndex;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(menuItem.label, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Progresso salvo! Próximo step liberado!'),
                  ),
                );
                final currentSavedStep = await prefs.getCurrentStep();
                if (index >= currentSavedStep) {
                  await prefs.saveCurrentStep(index + 1);
                }
              },
              child: const Text('Salvar Progresso'),
            ),

            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: () async {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Passos resetados!')),
                );
                await prefs.resetProgress(index);
              },
              child: const Text('Resetar Progresso'),
            ),

            const SizedBox(height: 8),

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
