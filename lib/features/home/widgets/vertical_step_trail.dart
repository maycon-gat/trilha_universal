import 'package:flutter/material.dart';
import 'package:trilha_universal/core/constants/app_colors.dart';

import 'menu_item.dart';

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
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: steps.map((item) {
        final completed = item.stepIndex < currentStep;
        final active = item.stepIndex == currentStep;
        final available = item.stepIndex <= currentStep;

        return GestureDetector(
          onTap: () {
            if (available) {
              final index = steps.indexOf(item);
              onStepTap?.call(index);
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Column(
              children: [
                Container(
                  width: 120,
                  height: 80,
                  decoration: BoxDecoration(
                    color: completed
                        ? AppColors.stepCompleted
                        : AppColors.stepBlocked,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: ColorFiltered(
                      colorFilter: available
                          ? const ColorFilter.mode(
                              Colors.transparent,
                              BlendMode.multiply,
                            )
                          : ColorFilter.mode(
                              AppColors.stepBlocked,
                              BlendMode.saturation,
                            ),
                      child: Image.asset(item.image, fit: BoxFit.fill),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: available
                        ? AppColors.textSecondary
                        : AppColors.textDisabled,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                if (item != steps.last)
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
