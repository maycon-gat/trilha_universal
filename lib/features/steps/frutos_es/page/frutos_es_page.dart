import 'package:flutter/material.dart';
import 'package:trilha_universal/core/constants/app_menu_items.dart';
import 'package:trilha_universal/features/steps/default_layout/page/default_layout.dart';

class FrutosEsPage extends StatelessWidget {
  const FrutosEsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultLayout(
      menuItem: AppMenuItems.stepFrutosES,
      child: Center(child: Text(AppMenuItems.stepFrutosES.label)),
    );
  }
}
