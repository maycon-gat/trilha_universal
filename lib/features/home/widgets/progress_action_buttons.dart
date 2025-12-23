import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/constants/app_strings.dart';
import 'package:trilha_universal/core/services/progress_service.dart';
import 'package:trilha_universal/core/services/user_prefs_service.dart';
import 'package:trilha_universal/core/widgets/app_dialogs.dart';
import 'package:trilha_universal/features/home/widgets/menu_item.dart';

class ProgressActionButtons extends StatelessWidget {
  final int stepIndex;

  const ProgressActionButtons({super.key, required this.stepIndex});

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

    return Wrap(
      alignment: WrapAlignment.center, // centraliza os botões
      spacing: 8, // Espaço horizontal entre os botões
      runSpacing: 8, // Espaço vertical quando quebra a linha
      children: [
        ElevatedButton(
          onPressed: () async {
            if (!context.mounted) return;

            final confirmed = await AppConfirmDialog.show(
              context,
              title: AppStrings.confirmationTitle,
              message: AppStrings.confirmSaveProgressMessage,
              confirmText: AppStrings.confirmButton,
              cancelText: AppStrings.cancelButton,
            );

            if (confirmed && context.mounted) {
              await progress.saveProgressIfNeeded(stepIndex);

              final gender = await UserPrefsService().getGender();
              final menuItems = gender == null
                  ? <MenuItem>[]
                  : getMenuItemsByGender(gender);
              final maxStepIndex = menuItems.isEmpty
                  ? -1
                  : menuItems
                        .map((m) => m.stepIndex)
                        .reduce((a, b) => a > b ? a : b);

              final message = (stepIndex == maxStepIndex)
                  ? AppStrings.progressCompletedMessage
                  : AppStrings.progressSavedMessage;

              if (context.mounted) {
                await AppAlertDialog.show(
                  context,
                  title: AppStrings.successTitle,
                  message: message,
                  buttonText: AppStrings.okButton,
                );
              }

              if (context.mounted) {
                await Future.delayed(const Duration(milliseconds: 300));
                if (context.mounted) context.replace('/home');
              }
            }
          },
          child: const Text(AppStrings.saveProgressButton),
        ),
        ElevatedButton(
          onPressed: () async {
            if (!context.mounted) return;

            final confirmed = await AppConfirmDialog.show(
              context,
              title: AppStrings.confirmationTitle,
              message: AppStrings.confirmResetProgressMessage,
              confirmText: AppStrings.confirmButton,
              cancelText: AppStrings.cancelButton,
            );

            if (confirmed && context.mounted) {
              await progress.resetProgress(stepIndex);
              if (context.mounted) {
                await AppAlertDialog.show(
                  context,
                  title: AppStrings.successTitle,
                  message: AppStrings.progressResetMessage,
                  buttonText: AppStrings.okButton,
                );
              }

              if (context.mounted) {
                await Future.delayed(const Duration(milliseconds: 300));
                if (context.mounted) context.replace('/home');
              }
            }
          },
          child: const Text(AppStrings.resetProgressButton),
        ),
        ElevatedButton(
          onPressed: () => _navigateBack(context),
          child: const Text(AppStrings.backToHomeButton),
        ),
      ],
    );
  }
}
