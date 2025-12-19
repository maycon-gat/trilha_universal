import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/services/user_prefs_service.dart';
import 'package:trilha_universal/features/home/widgets/menu_item.dart';

class GodllywoodPage extends StatelessWidget {
  final MenuItem menuItem;

  const GodllywoodPage({super.key, required this.menuItem});

  @override
  Widget build(BuildContext context) {
    final prefs = UserPrefsService();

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
                await prefs.saveProgressIfNeeded(menuItem.stepIndex);
              },
              child: const Text('Salvar Progresso'),
            ),
            
            ElevatedButton(
              onPressed: () async {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Passos resetados!')),
                );
                await prefs.resetProgress(menuItem.stepIndex);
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
