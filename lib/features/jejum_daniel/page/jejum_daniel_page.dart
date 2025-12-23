import 'package:flutter/material.dart';
import 'package:trilha_universal/core/constants/app_menu_items.dart';
import 'package:trilha_universal/features/home/widgets/progress_action_buttons.dart';

class JejumDanielPage extends StatelessWidget {
  static const menuItem = AppMenuItems.jejumDaniel;

  const JejumDanielPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(menuItem.label)),
      body: Center(child: Text('Conteúdo da página')),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ProgressActionButtons(stepIndex: menuItem.stepIndex),
        ),
      ),
    );
  }
}
