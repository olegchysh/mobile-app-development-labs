import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/device.dart';
import 'package:my_project/ui/widgets/device_tile.dart';

class DeviceList extends StatelessWidget {
  const DeviceList({
    required this.devices,
    required this.onUpdate,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  final Future<List<Device>> devices;
  final ValueChanged<Device> onUpdate;
  final ValueChanged<Device> onEdit;
  final ValueChanged<Device> onDelete;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Device>>(
      future: devices,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('${snapshot.error}', textAlign: TextAlign.center);
        }
        final items = snapshot.data;
        if (items == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (items.isEmpty) {
          return const Text('Пристроїв ще немає', textAlign: TextAlign.center);
        }

        return Column(
          children: [
            for (final device in items)
              DeviceTile(
                device: device,
                onToggle: (value) => onUpdate(device.copyWith(isOn: value)),
                onEdit: () => onEdit(device),
                onDelete: () => onDelete(device),
              ),
          ],
        );
      },
    );
  }
}
