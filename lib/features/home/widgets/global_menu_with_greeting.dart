import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/constants/app_colors.dart';
import 'package:trilha_universal/core/constants/app_strings.dart';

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
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 4),
                  Text(welcomeText, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          IconButton(
            icon: const Icon(
              Icons.settings,
              color: AppColors.textPrimary,
              size: 30,
            ),
            onPressed: () => context.go(configRoute),
          ),
        ],
      ),
    );
  }
}
