import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/constants/app_strings.dart';
import 'package:trilha_universal/core/constants/app_colors.dart';

class GlobalMenuWithGreeting extends StatelessWidget {
  final String configRoute;
  final String? userName;
  final String? gender;

  const GlobalMenuWithGreeting({
    super.key,
    required this.configRoute,
    this.userName,
    this.gender,
  });

  @override
  Widget build(BuildContext context) {
    String welcomeText = AppStrings.welcomeBack;
    if (gender != null) {
      if (gender == AppStrings.maleOption) {
        welcomeText = AppStrings.welcomeBackMale;
      } else if (gender == AppStrings.femaleOption) {
        welcomeText = AppStrings.welcomeBackFemale;
      }
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (userName != null && userName!.isNotEmpty)
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Olá, $userName 👋',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    welcomeText,
                    style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          IconButton(
            icon: const Icon(Icons.settings, color: AppColors.textPrimary),
            onPressed: () => context.go(configRoute),
          ),
        ],
      ),
    );
  }
}
