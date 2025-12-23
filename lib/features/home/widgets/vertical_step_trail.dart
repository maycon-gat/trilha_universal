import 'package:flutter/material.dart';
import 'package:trilha_universal/core/constants/app_colors.dart';
import 'package:trilha_universal/core/constants/app_strings.dart';
import 'package:trilha_universal/core/widgets/app_dialogs.dart';
import 'package:trilha_universal/core/widgets/menu_item.dart';

class VerticalStepTrail extends StatelessWidget {
  final List<MenuItem> steps;
  final int currentStep;
  final void Function(int)? onStepTap;

  const VerticalStepTrail({
    super.key,
    required this.steps,
    this.currentStep = 0,
    this.onStepTap,
  });

  @override
  Widget build(BuildContext context) {
    // Filtra apenas os steps completados + o próximo step
    final visibleSteps = steps.where((item) {
      return item.stepIndex <= currentStep + 1;
    }).toList();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: visibleSteps.map((item) {
        final completed = item.stepIndex < currentStep;
        final active = item.stepIndex == currentStep;
        final available = item.stepIndex <= currentStep;

        return GestureDetector(
          onTap: () async {
            // índice original na lista completa
            final index = steps.indexOf(item);
            if (available) {
              onStepTap?.call(index);
            } else {
              await AppAlertDialog.show(
                context,
                title: AppStrings.blockedTitle,
                message: AppStrings.blockedMessage,
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Column(
              children: [
                Container(
                  width: 110,
                  height: 65,
                  decoration: BoxDecoration(
                    color: completed
                        ? AppColors.stepCompleted
                        : AppColors.stepBlocked,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ColorFiltered(
                          colorFilter: available
                              ? const ColorFilter.mode(
                                  Colors.transparent,
                                  BlendMode.multiply,
                                )
                              : const ColorFilter.mode(
                                  Colors.grey,
                                  BlendMode.saturation,
                                ),
                          child: Image.asset(item.image, fit: BoxFit.fill),
                        ),
                        if (!available)
                          Container(color: Colors.black.withValues(alpha: 0.7)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: available
                        ? AppColors.textPrimary
                        : AppColors.textDisabled,
                  ),
                ),
                const SizedBox(height: 10),
                if (item != visibleSteps.last)
                  Container(
                    width: 4,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: completed
                            ? [AppColors.stepCompleted, AppColors.stepCompleted]
                            : active
                            ? [AppColors.stepCompleted, AppColors.stepBlocked]
                            : [AppColors.stepBlocked, AppColors.stepBlocked],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
