import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/app_exception.dart';
import 'package:my_project/domain/user.dart';
import 'package:my_project/domain/validators.dart';
import 'package:my_project/services.dart';
import 'package:my_project/ui/widgets/app_button.dart';
import 'package:my_project/ui/widgets/app_text_field.dart';
import 'package:my_project/ui/widgets/page_body.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({required this.services, super.key});

  final Services services;

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!await widget.services.network.isOnline()) {
      _showMessage('Немає інтернету');
      return;
    }
    if (!mounted) {
      return;
    }

    setState(() => _isLoading = true);
    try {
      final user = User(name: _name.text.trim(), email: _email.text.trim());
      await widget.services.auth.register(user, _password.text);
    } on AppException catch (error) {
      _showMessage(error.message);
      if (mounted) {
        setState(() => _isLoading = false);
      }
      return;
    }

    if (mounted) {
      await Navigator.pushNamedAndRemoveUntil(
        context,
        '/main',
        (route) => false,
      );
    }
  }

  void _showMessage(String text) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Реєстрація')),
      body: Form(
        key: _formKey,
        child: PageBody(
          children: [
            AppTextField(
              label: "Ім'я",
              icon: Icons.person,
              controller: _name,
              validator: validateName,
            ),
            AppTextField(
              label: 'Пошта',
              icon: Icons.email,
              controller: _email,
              validator: validateEmail,
            ),
            AppTextField(
              label: 'Пароль',
              icon: Icons.lock,
              controller: _password,
              validator: validatePassword,
              isPassword: true,
            ),
            AppButton(
              text: 'Зареєструватися',
              isLoading: _isLoading,
              onPressed: _register,
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Вже є акаунт'),
            ),
          ],
        ),
      ),
    );
  }
}
