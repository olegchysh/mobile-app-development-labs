import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/validators.dart';
import 'package:my_project/logic/auth_cubit.dart';
import 'package:my_project/ui/widgets/app_text_field.dart';
import 'package:my_project/ui/widgets/auth_button.dart';
import 'package:my_project/ui/widgets/page_body.dart';
import 'package:my_project/ui/widgets/page_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().login(_email.text.trim(), _password.text);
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
            AuthButton(text: 'Увійти', onPressed: _login),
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
