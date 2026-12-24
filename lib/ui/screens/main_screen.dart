import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/app_exception.dart';
import 'package:my_project/domain/device.dart';
import 'package:my_project/services.dart';
import 'package:my_project/ui/widgets/device_dialog.dart';
import 'package:my_project/ui/widgets/device_list.dart';
import 'package:my_project/ui/widgets/main_layout.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({required this.services, super.key});

  final Services services;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late Future<List<Device>> _devices;
  bool _isOnline = true;
  String? _temperature;
  StreamSubscription<String>? _sensorSubscription;
  StreamSubscription<bool>? _networkSubscription;

  @override
  void initState() {
    super.initState();
    _devices = widget.services.devices.getDevices();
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
    if (isOnline) {
      widget.services.sensors.connect();
    } else {
      widget.services.sensors.disconnect();
    }
    if (isOnline && !_isOnline) {
      _reload();
    }
    setState(() => _isOnline = isOnline);
  }

  void _reload() {
    setState(() {
      _devices = widget.services.devices.getDevices();
    });
  }

  Future<void> _change(Future<void> action) async {
    try {
      await action;
      if (mounted) {
        _reload();
      }
    } on AppException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.message)));
      }
    }
  }

  Future<String?> _askName([String name = '']) {
    return showDialog<String>(
      context: context,
      builder: (context) => DeviceDialog(name: name),
    );
  }

  Future<void> _addDevice() async {
    final name = await _askName();
    if (name != null) {
      await _change(widget.services.devices.addDevice(name));
    }
  }

  Future<void> _editDevice(Device device) async {
    final name = await _askName(device.name);
    if (name != null) {
      await _updateDevice(device.copyWith(name: name));
    }
  }

  Future<void> _updateDevice(Device device) {
    return _change(widget.services.devices.updateDevice(device));
  }

  Future<void> _deleteDevice(Device device) {
    return _change(widget.services.devices.deleteDevice(device.id));
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      isOnline: _isOnline,
      temperature: _temperature,
      onAdd: _addDevice,
      devices: DeviceList(
        devices: _devices,
        onUpdate: _updateDevice,
        onEdit: _editDevice,
        onDelete: _deleteDevice,
      ),
    );
  }
}
