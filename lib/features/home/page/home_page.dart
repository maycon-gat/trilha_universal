import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/constants/app_colors.dart';
import 'package:trilha_universal/core/services/progress_service.dart';
import 'package:trilha_universal/core/services/user_prefs_service.dart';
import 'package:trilha_universal/core/widgets/menu_item.dart';
import 'package:trilha_universal/features/home/widgets/global_menu_with_greeting.dart';
import 'package:trilha_universal/features/home/widgets/vertical_step_trail.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _prefs = UserPrefsService();
  final _progress = ProgressService();

  String? _name;
  String? _gender;
  bool _loading = true;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final name = await _prefs.getName();
    final gender = await _prefs.getGender();
    final savedStep = await _progress.getCurrentStep();

    if (!mounted) return;

    setState(() {
      _name = name;
      _gender = gender;
      _currentStep = savedStep;
      _loading = false;
    });
  }

  List<MenuItem> get filteredMenuItems =>
      _gender == null ? [] : getMenuItemsByGender(_gender!);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.textPrimary),
              )
            : CustomScrollView(
                slivers: [
                  /// =========================
                  /// SLIVER APP BAR COLAPSÁVEL
                  /// =========================
                  SliverAppBar(
                    pinned: true,
                    floating: false,
                    expandedHeight: 100,
                    automaticallyImplyLeading: false,
                    elevation: 0,
                    backgroundColor: AppColors.primaryBackgroundColor,

                    flexibleSpace: FlexibleSpaceBar(
                      collapseMode: CollapseMode.pin,
                      background: Align(
                        alignment: Alignment.bottomLeft,
                        child: GlobalMenuWithGreeting(
                          userName: _name ?? '',
                          gender: _gender,
                        ),
                      ),
                    ),
                  ),

                  /// =========================
                  /// CONTEÚDO ROLÁVEL
                  /// =========================
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 500),
                          child: VerticalStepTrail(
                            steps: filteredMenuItems,
                            currentStep: _currentStep,
                            onStepTap: (index) {
                              if (!context.mounted) return;
                              final item = filteredMenuItems[index];
                              context.push(item.route, extra: item.stepIndex);
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
