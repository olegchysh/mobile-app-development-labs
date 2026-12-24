import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/device.dart';

class DeviceTile extends StatelessWidget {
  const DeviceTile({
    required this.device,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  final Device device;
  final ValueChanged<bool> onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Switch(value: device.isOn, onChanged: onToggle),
        title: Text(device.name),
        subtitle: Text(device.isOn ? 'Увімкнено' : 'Вимкнено'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Редагувати ${device.name}',
              icon: const Icon(Icons.edit),
              onPressed: onEdit,
            ),
            IconButton(
              tooltip: 'Видалити ${device.name}',
              icon: const Icon(Icons.delete),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
