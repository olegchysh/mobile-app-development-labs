import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/app_exception.dart';
import 'package:my_project/domain/validators.dart';
import 'package:my_project/services.dart';
import 'package:my_project/ui/widgets/app_button.dart';
import 'package:my_project/ui/widgets/app_text_field.dart';
import 'package:my_project/ui/widgets/page_body.dart';
import 'package:my_project/ui/widgets/page_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({required this.services, super.key});

  final Services services;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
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
      await widget.services.auth.login(_email.text.trim(), _password.text);
    } on AppException catch (error) {
      _showMessage(error.message);
      if (mounted) {
        setState(() => _isLoading = false);
      }
      return;
    }

    if (mounted) {
      await Navigator.pushReplacementNamed(context, '/main');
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
      body: Form(
        key: _formKey,
        child: PageBody(
          children: [
            const PageHeader(
              icon: Icons.eco,
              title: 'Розумна теплиця',
              subtitle: 'Увійдіть, щоб продовжити',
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
            AppButton(text: 'Увійти', isLoading: _isLoading, onPressed: _login),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/register'),
              child: const Text('Створити акаунт'),
            ),
          ],
        ),
      ),
    );
  }
}
