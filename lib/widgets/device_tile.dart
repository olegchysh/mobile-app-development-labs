import 'package:material_ui/material_ui.dart';
import 'package:my_project/mock_data.dart';

class DeviceTile extends StatefulWidget {
  const DeviceTile({required this.device, super.key});

  final Device device;

  @override
  State<DeviceTile> createState() => _DeviceTileState();
}

class _DeviceTileState extends State<DeviceTile> {
  late bool _isOn = widget.device.isOn;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: SwitchListTile(
        secondary: Icon(widget.device.icon),
        title: Text(widget.device.name),
        subtitle: Text(_isOn ? 'Увімкнено' : 'Вимкнено'),
        value: _isOn,
        onChanged: (value) {
          setState(() {
            _isOn = value;
          });
        },
      ),
    );
  }
}
