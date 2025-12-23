import 'package:flutter/material.dart';
import 'package:trilha_universal/core/constants/app_menu_items.dart';
import 'package:trilha_universal/features/steps/default_layout/page/default_layout.dart';

class BuscaESPage extends StatelessWidget {
  const BuscaESPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultLayout(
      menuItem: AppMenuItems.stepBuscaES,
      child: Center(child: Text(AppMenuItems.stepBuscaES.label)),
    );
  }
}
