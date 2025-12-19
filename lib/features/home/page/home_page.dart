import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/services/user_prefs_service.dart';
import 'package:trilha_universal/features/home/widgets/global_menu_with_greeting.dart';
import 'package:trilha_universal/features/home/widgets/menu_item.dart';
import 'package:trilha_universal/features/home/widgets/vertical_step_trail.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _prefs = UserPrefsService();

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
    final savedStep = await _prefs.getCurrentStep();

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
      backgroundColor: const Color(0xFF051025),
      body: SafeArea(
        child: Stack(
          children: [
            GlobalMenuWithGreeting(
              configRoute: '/register',
              userName: _name ?? "Amigo",
              gender: _gender,
            ),
            Center(
              child: _loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          VerticalStepTrail(
                            steps: filteredMenuItems,
                            currentStep: _currentStep,
                            onStepTap: (index) {
                              final item = filteredMenuItems[index];
                              context.go(item.route, extra: item.stepIndex);
                            },
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'Progresso da sua jornada',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
