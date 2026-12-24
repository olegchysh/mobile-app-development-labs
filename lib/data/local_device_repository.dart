import 'dart:convert';

import 'package:my_project/domain/device.dart';
import 'package:my_project/domain/device_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalDeviceRepository implements DeviceRepository {
  static const _key = 'devices';

  static const _defaultDevices = [
    Device(id: '1', name: 'Полив', isOn: true),
    Device(id: '2', name: 'Вентиляція'),
  ];

  @override
  Future<List<Device>> getDevices() async {
    final prefs = await SharedPreferences.getInstance();
    final text = prefs.getString(_key);
    if (text == null) {
      return _defaultDevices;
    }

    final list = jsonDecode(text) as List<dynamic>;
    return [
      for (final item in list) Device.fromJson(item as Map<String, dynamic>),
    ];
  }

  @override
  Future<void> addDevice(String name) async {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    final devices = await getDevices();
    await saveDevices([...devices, Device(id: id, name: name)]);
  }

  @override
  Future<void> updateDevice(Device device) async {
    final devices = await getDevices();
    await saveDevices(
      devices.map((item) => item.id == device.id ? device : item).toList(),
    );
  }

  @override
  Future<void> deleteDevice(String id) async {
    final devices = await getDevices();
    await saveDevices(devices.where((item) => item.id != id).toList());
  }

  Future<void> saveDevices(List<Device> devices) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(devices));
  }
}
