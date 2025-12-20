import 'package:flutter/material.dart';
import 'package:trilha_universal/core/constants/app_menu_items.dart';
import 'package:trilha_universal/features/home/widgets/progress_action_buttons.dart';

class GodllywoodPage extends StatelessWidget {
  static const menuItem = AppMenuItems.godllywood;

  const GodllywoodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(menuItem.label, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ProgressActionButtons(stepIndex: menuItem.stepIndex),
          ],
        ),
      ),
    );
  }
}
