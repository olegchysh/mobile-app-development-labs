import 'package:material_ui/material_ui.dart';
import 'package:my_project/widgets/app_button.dart';
import 'package:my_project/widgets/app_text_field.dart';
import 'package:my_project/widgets/page_body.dart';
import 'package:my_project/widgets/page_header.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageBody(
        children: [
          const PageHeader(
            icon: Icons.eco,
            title: 'Розумна теплиця',
            subtitle: 'Увійдіть, щоб продовжити',
          ),
          const AppTextField(label: 'Пошта', icon: Icons.email),
          const AppTextField(
            label: 'Пароль',
            icon: Icons.lock,
            isPassword: true,
          ),
          AppButton(
            text: 'Увійти',
            onPressed: () => Navigator.pushReplacementNamed(context, '/main'),
          ),
          TextButton(
            onPressed: () => Navigator.pushNamed(context, '/register'),
            child: const Text('Створити акаунт'),
          ),
        ],
      ),
    );
  }
}
