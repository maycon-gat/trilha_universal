import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/services/user_prefs_service.dart';

import '../widgets/widgets.dart';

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

    final safeStep = savedStep.clamp(0, menuItems.length - 1);

    if (!mounted) return;

    setState(() {
      _name = name;
      _gender = gender;
      _currentStep = safeStep;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF051025),
      body: SafeArea(
        child: Stack(
          children: [
            // =====================
            // Menu + Saudação
            // =====================
            GlobalMenuWithGreeting(
              configRoute: '/register',
              userName: _name ?? "Amigo",
              gender: _gender,
            ),

            // =====================
            // Conteúdo Central
            // =====================
            Center(
              child: _loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          VerticalStepTrail(
                            steps: menuItems,
                            currentStep: _currentStep,
                            onStepTap: (index) async {
                              context.go(menuItems[index].route);
                              if (index > _currentStep) {
                                await _prefs.saveCurrentStep(index);
                                setState(() => _currentStep = index);
                              }
                            },
                          ),

                          const SizedBox(height: 24),

                          const Text(
                            "Progresso da sua jornada",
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
