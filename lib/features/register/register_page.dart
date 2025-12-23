import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/constants/app_colors.dart';
import 'package:trilha_universal/core/constants/app_strings.dart';
import 'package:trilha_universal/core/services/user_prefs_service.dart';
import 'package:trilha_universal/core/widgets/app_dialogs.dart';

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

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    await _service.saveUser(
      name: _nameController.text.trim(),
      gender: _gender!,
    );

    if (mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        if (_hasUser) {
          if (mounted) context.go('/home');
        } else {
          if (mounted) {
            AppAlertDialog.show(
              context,
              title: AppStrings.confirmationTitle,
              message: AppStrings.registrationIncompleteMessage,
              buttonText: AppStrings.okButton,
            );
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text(AppStrings.registerTitle)),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: AppStrings.nameLabel,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r"[\p{L}\s'-]", unicode: true),
                    ),
                  ],
                  validator: (value) {
                    final text = value?.trim() ?? '';
                    if (text.isEmpty) return AppStrings.nameEmptyError;
                    if (text.length < 2) return AppStrings.nameShortError;
                    final regex = RegExp(r"^[\p{L}\s'-]+$", unicode: true);
                    if (!regex.hasMatch(text)) {
                      return AppStrings.nameInvalidError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _gender,
                  decoration: const InputDecoration(
                    labelText: AppStrings.genderLabel,
                  ),
                  dropdownColor: AppColors.dropdownBackgroundColor,
                  items: const [
                    DropdownMenuItem(
                      value: AppStrings.maleOption,
                      child: Text(AppStrings.maleOption),
                    ),
                    DropdownMenuItem(
                      value: AppStrings.femaleOption,
                      child: Text(AppStrings.femaleOption),
                    ),
                  ],
                  onChanged: (value) => setState(() => _gender = value),
                  validator: (value) =>
                      value == null ? AppStrings.genderSelectError : null,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: const Text(AppStrings.continueButton),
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
