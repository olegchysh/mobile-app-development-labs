import 'package:material_ui/material_ui.dart';
import 'package:my_flashlight_plugin/my_flashlight_plugin.dart';
import 'package:my_project/ui/widgets/show_message.dart';

class FlashlightSecret extends StatelessWidget {
  const FlashlightSecret({required this.child, super.key});

  final Widget child;

  Future<void> _toggle(BuildContext context) async {
    try {
      final isOn = await MyFlashlightPlugin.toggle();
      if (context.mounted) {
        showMessage(context, isOn ? 'Ліхтарик увімкнено' : 'Ліхтарик вимкнено');
      }
    } on FlashlightException catch (error) {
      if (context.mounted) {
        await _showError(context, error.message);
      }
    }
  }

  Future<void> _showError(BuildContext context, String message) {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ліхтарик недоступний'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Зрозуміло'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onLongPress: () => _toggle(context), child: child);
  }
}
