import 'package:shared_preferences/shared_preferences.dart';

/// Serviço singleton para gerenciar o progresso da jornada.
/// Utiliza SharedPreferences como armazenamento local.
class ProgressService {
  static final ProgressService _instance = ProgressService._internal();
  static SharedPreferences? _prefs;

  static const _keyCurrentStep = 'current_step';

  factory ProgressService() => _instance;
  ProgressService._internal();

  Future<SharedPreferences> _getPrefs() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<void> saveCurrentStep(int value, {bool force = false}) async {
    final prefs = await _getPrefs();
    final currentStep = prefs.getInt(_keyCurrentStep) ?? 0;
    if (force || value > currentStep) {
      await prefs.setInt(_keyCurrentStep, value);
    }
  }

  Future<int> getCurrentStep() async {
    final prefs = await _getPrefs();
    return prefs.getInt(_keyCurrentStep) ?? 0;
  }

  Future<void> resetStepsFrom(int stepIndex) async {
    await saveCurrentStep(stepIndex, force: true);
  }

  /// Salva progresso apenas se o step é o ativo atualmente
  /// Incrementa para liberar o próximo step
  Future<void> saveProgressIfNeeded(int stepIndex) async {
    final currentSavedStep = await getCurrentStep();
    // Só permite salvar se é o step exatamente ativo agora
    if (stepIndex == currentSavedStep) {
      await saveCurrentStep(stepIndex + 1);
    }
  }

  /// Reseta o progresso invalidando apenas os próximos cards
  /// O card atual e anteriores permanecem válidos
  /// Reset do step X → currentStep = X (invalida X+1, X+2...)
  Future<void> resetProgress(int stepIndex) async {
    await resetStepsFrom(stepIndex);
  }
}
