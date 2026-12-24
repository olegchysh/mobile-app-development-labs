import 'package:my_project/domain/device.dart';

abstract class DeviceRepository {
  Future<List<Device>> getDevices();

  Future<void> addDevice(String name);

  Future<void> updateDevice(Device device);

  Future<void> deleteDevice(String id);
}
