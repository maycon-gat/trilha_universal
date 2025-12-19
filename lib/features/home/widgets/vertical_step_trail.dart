import 'package:flutter/material.dart';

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
      children: List.generate(steps.length, (index) {
        final completed = index < currentStep;
        final active = index == currentStep;
        final item = steps[index];

        // Determina se o step está disponível
        final available = index == 0 || index <= currentStep;

        return GestureDetector(
          onTap: () {
            if (available) {
              onStepTap?.call(index);
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Column(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 120,
                      height: 80,
                      decoration: BoxDecoration(
                        color: available
                            ? (active
                                  ? Colors.blue
                                  : completed
                                  ? Colors.green
                                  : Colors.blue)
                            : Colors.grey[800],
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
                              : const ColorFilter.mode(
                                  Colors.grey,
                                  BlendMode.saturation,
                                ),
                          child: Image.asset(item.image, fit: BoxFit.fill),
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.label,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: available ? Colors.white70 : Colors.grey[400],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                if (index != steps.length - 1) ...[
                  const SizedBox(height: 15),
                  Container(
                    width: 4,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: index < currentStep
                            ? [Colors.green, Colors.green]
                            : index == currentStep
                            ? [Colors.green, Colors.grey[800]!]
                            : [Colors.grey[800]!, Colors.grey[800]!],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      }),
    );
  }
}
