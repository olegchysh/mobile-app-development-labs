import 'package:material_ui/material_ui.dart';

class AppButton extends StatelessWidget {
  const AppButton({required this.text, required this.onPressed, super.key});

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: FilledButton(onPressed: onPressed, child: Text(text)),
    );
  }
}
