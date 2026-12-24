import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/device.dart';
import 'package:my_project/services.dart';
import 'package:my_project/ui/widgets/device_dialog.dart';
import 'package:my_project/ui/widgets/device_tile.dart';
import 'package:my_project/ui/widgets/offline_banner.dart';
import 'package:my_project/ui/widgets/section_title.dart';
import 'package:my_project/ui/widgets/sensor_grid.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({required this.services, super.key});

  final Services services;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Device> _devices = [];
  bool _isLoading = true;
  bool _isOnline = true;
  String? _temperature;
  StreamSubscription<String>? _sensorSubscription;
  StreamSubscription<bool>? _networkSubscription;

  @override
  void initState() {
    super.initState();
    _loadDevices();
    _sensorSubscription = widget.services.sensors.temperature.listen(
      (value) => setState(() => _temperature = value),
    );
    _networkSubscription = widget.services.network.onStatusChanged.listen(
      _onNetworkChanged,
    );
    _checkNetwork();
  }

  @override
  void dispose() {
    _sensorSubscription?.cancel();
    _networkSubscription?.cancel();
    widget.services.sensors.disconnect();
    super.dispose();
  }

  Future<void> _checkNetwork() async {
    final isOnline = await widget.services.network.isOnline();
    if (mounted) {
      _onNetworkChanged(isOnline);
    }
  }

  void _onNetworkChanged(bool isOnline) {
    setState(() => _isOnline = isOnline);
    if (isOnline) {
      widget.services.sensors.connect();
    } else {
      widget.services.sensors.disconnect();
    }
  }

  Future<void> _loadDevices() async {
    final devices = await widget.services.devices.getDevices();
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
      await widget.services.devices.addDevice(name);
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
    await widget.services.devices.updateDevice(device);
    await _loadDevices();
  }

  Future<void> _deleteDevice(Device device) async {
    await widget.services.devices.deleteDevice(device.id);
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
        child: Column(
          children: [
            if (!_isOnline) const OfflineBanner(),
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
      children: [
        const SectionTitle('Датчики'),
        SensorGrid(temperature: _temperature),
        const SectionTitle('Пристрої'),
        if (_isLoading) const Center(child: CircularProgressIndicator()),
        for (final device in _devices)
          DeviceTile(
            device: device,
            onToggle: (value) => _updateDevice(device.copyWith(isOn: value)),
            onEdit: () => _editDevice(device),
            onDelete: () => _deleteDevice(device),
          ),
      ],
    );
  }
}
