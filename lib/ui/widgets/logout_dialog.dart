import 'package:material_ui/material_ui.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Вийти з акаунта?'),
      content: const Text('Потрібно буде знову ввести пароль.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Скасувати'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Так, вийти'),
        ),
      ],
    );
  }
}
