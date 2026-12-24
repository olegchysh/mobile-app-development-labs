import 'package:material_ui/material_ui.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    super.key,
  });

  final String text;
  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: isLoading
          ? const Center(child: CircularProgressIndicator())
          : FilledButton(onPressed: onPressed, child: Text(text)),
    );
  }
}
