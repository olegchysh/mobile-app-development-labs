import 'package:material_ui/material_ui.dart';
import 'package:my_project/widgets/app_button.dart';
import 'package:my_project/widgets/app_text_field.dart';
import 'package:my_project/widgets/page_body.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Реєстрація')),
      body: PageBody(
        children: [
          const AppTextField(label: "Ім'я", icon: Icons.person),
          const AppTextField(label: 'Пошта', icon: Icons.email),
          const AppTextField(
            label: 'Пароль',
            icon: Icons.lock,
            isPassword: true,
          ),
          const AppTextField(
            label: 'Повторіть пароль',
            icon: Icons.lock,
            isPassword: true,
          ),
          AppButton(
            text: 'Зареєструватися',
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/main',
              (route) => false,
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Вже є акаунт'),
          ),
        ],
      ),
    );
  }
}
