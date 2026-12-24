import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/user.dart';
import 'package:my_project/domain/validators.dart';
import 'package:my_project/logic/auth_cubit.dart';
import 'package:my_project/ui/widgets/app_text_field.dart';
import 'package:my_project/ui/widgets/auth_button.dart';
import 'package:my_project/ui/widgets/page_body.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _register() {
    if (_formKey.currentState!.validate()) {
      final user = User(name: _name.text.trim(), email: _email.text.trim());
      context.read<AuthCubit>().register(user, _password.text);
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
            AuthButton(text: 'Зареєструватися', onPressed: _register),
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
