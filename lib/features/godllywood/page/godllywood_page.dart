import 'package:flutter/material.dart';
import 'package:trilha_universal/core/constants/app_menu_items.dart';
import 'package:trilha_universal/features/home/widgets/progress_action_buttons.dart';

class GodllywoodPage extends StatelessWidget {
  static const menuItem = AppMenuItems.godllywood;

  const GodllywoodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(menuItem.label)),
      body: Column(
        children: [
          Expanded(child: Center(child: Text('Conteúdo da página'))),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ProgressActionButtons(stepIndex: menuItem.stepIndex),
            ),
          ),
        ],
      ),
    );
  }
}
