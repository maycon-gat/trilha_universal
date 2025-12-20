import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/constants/app_strings.dart';
import 'package:trilha_universal/core/services/progress_service.dart';

class ProgressActionButtons extends StatelessWidget {
  final int stepIndex;

  const ProgressActionButtons({super.key, required this.stepIndex});

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _navigateBack(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = ProgressService();

    return Column(
      children: [
        ElevatedButton(
          onPressed: () async {
            if (!context.mounted) return;
            _showSnackBar(context, AppStrings.progressSavedMessage);
            await progress.saveProgressIfNeeded(stepIndex);
            if (context.mounted) {
              // Aguarda um pouco para garantir persistência
              await Future.delayed(const Duration(milliseconds: 300));
              if (context.mounted) context.replace('/home');
            }
          },
          child: const Text(AppStrings.saveProgressButton),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () async {
            if (!context.mounted) return;
            _showSnackBar(context, AppStrings.progressResetMessage);
            await progress.resetProgress(stepIndex);
            if (context.mounted) {
              // Aguarda um pouco para garantir persistência
              await Future.delayed(const Duration(milliseconds: 300));
              if (context.mounted) context.replace('/home');
            }
          },
          child: const Text(AppStrings.resetProgressButton),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => _navigateBack(context),
          child: const Text(AppStrings.backToHomeButton),
        ),
      ],
    );
  }
}
