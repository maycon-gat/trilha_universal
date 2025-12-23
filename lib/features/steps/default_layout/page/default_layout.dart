import 'package:flutter/material.dart';
import 'package:trilha_universal/core/widgets/menu_item.dart';
import 'package:trilha_universal/core/widgets/progress_action_buttons.dart';

class DefaultLayout extends StatelessWidget {
  final MenuItem menuItem;
  final Widget child;
  final bool scrollable;

  const DefaultLayout({
    super.key,
    required this.menuItem,
    required this.child,
    this.scrollable = true,
  });

  @override
  Widget build(BuildContext context) {
    final content = scrollable
        ? SingleChildScrollView(padding: const EdgeInsets.all(16), child: child)
        : Padding(padding: const EdgeInsets.all(16), child: child);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) => false,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: null,
          title: Text(
            menuItem.label,
            softWrap: true,
            overflow: TextOverflow.visible,
            textAlign: TextAlign.center,
          ),
        ),
        body: Column(
          children: [
            Expanded(child: content),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ProgressActionButtons(stepIndex: menuItem.stepIndex),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
