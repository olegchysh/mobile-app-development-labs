import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/device.dart';
import 'package:my_project/domain/device_repository.dart';
import 'package:my_project/ui/widgets/device_dialog.dart';
import 'package:my_project/ui/widgets/device_tile.dart';
import 'package:my_project/ui/widgets/section_title.dart';
import 'package:my_project/ui/widgets/sensor_grid.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({required this.deviceRepository, super.key});

  final DeviceRepository deviceRepository;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Device> _devices = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDevices();
  }

  Future<void> _loadDevices() async {
    final devices = await widget.deviceRepository.getDevices();
    if (!mounted) {
      return;
    }
    setState(() {
      _devices = devices;
      _isLoading = false;
    });
  }

  Future<void> _addDevice() async {
    final name = await showDialog<String>(
      context: context,
      builder: (context) => const DeviceDialog(),
    );
    if (name != null) {
      await widget.deviceRepository.addDevice(name);
      await _loadDevices();
    }
  }

  Future<void> _editDevice(Device device) async {
    final name = await showDialog<String>(
      context: context,
      builder: (context) => DeviceDialog(name: device.name),
    );
    if (name != null) {
      await _updateDevice(device.copyWith(name: name));
    }
  }

  Future<void> _updateDevice(Device device) async {
    await widget.deviceRepository.updateDevice(device);
    await _loadDevices();
  }

  Future<void> _deleteDevice(Device device) async {
    await widget.deviceRepository.deleteDevice(device.id);
    await _loadDevices();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Моя теплиця'),
        actions: [
          IconButton(
            tooltip: 'Профіль',
            icon: const Icon(Icons.account_circle),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Додати пристрій',
        onPressed: _addDevice,
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
          children: [
            const SectionTitle('Датчики'),
            const SensorGrid(),
            const SectionTitle('Пристрої'),
            if (_isLoading) const Center(child: CircularProgressIndicator()),
            for (final device in _devices)
              DeviceTile(
                device: device,
                onToggle: (value) =>
                    _updateDevice(device.copyWith(isOn: value)),
                onEdit: () => _editDevice(device),
                onDelete: () => _deleteDevice(device),
              ),
          ],
        ),
      ),
    );
  }
}
