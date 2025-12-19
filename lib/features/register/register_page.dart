import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/services/user_prefs_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String? _gender;

  final _service = UserPrefsService();

  bool _hasUser = false;

  Future<void> _loadUser() async {
    final name = await _service.getName();
    final gender = await _service.getGender();

    _hasUser = (name != null && name.isNotEmpty && gender != null);

    if (mounted) {
      setState(() {
        _nameController.text = name ?? '';
        _gender = gender;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  void _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    await _service.saveUser(
      name: _nameController.text.trim(),
      gender: _gender!,
    );

    if (mounted) context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        if (_hasUser) {
          context.go('/home');
        } else {
          final messenger = ScaffoldMessenger.of(context);
          messenger.clearMaterialBanners();

          messenger.showMaterialBanner(
            MaterialBanner(
              backgroundColor: Colors.red.shade700,
              content: const Text(
                'Complete o cadastro para continuar',
                style: TextStyle(color: Colors.white),
              ),
              actions: [
                TextButton(
                  onPressed: () => messenger.hideCurrentMaterialBanner(),
                  child: const Text(
                    'OK',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Cadastro')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nome',
                    border: OutlineInputBorder(),
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r"[A-Za-zÀ-ÖØ-öø-ÿ\s]"),
                    ),
                  ],
                  validator: (value) {
                    final text = value?.trim() ?? '';
                    if (text.isEmpty) return 'Informe seu nome';
                    if (text.length < 2) return 'Nome muito curto';
                    final regex = RegExp(r"^[A-Za-zÀ-ÖØ-öø-ÿ\s]+$");
                    if (!regex.hasMatch(text)) return 'Digite apenas letras';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _gender,
                  decoration: const InputDecoration(
                    labelText: 'Sexo',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Masculino',
                      child: Text('Masculino'),
                    ),
                    DropdownMenuItem(
                      value: 'Feminino',
                      child: Text('Feminino'),
                    ),
                  ],
                  onChanged: (value) => setState(() => _gender = value),
                  validator: (value) =>
                      value == null ? 'Selecione o sexo' : null,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Continuar'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
