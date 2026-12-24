import 'package:my_project/data/api_client.dart';
import 'package:my_project/data/local_cache.dart';
import 'package:my_project/domain/app_exception.dart';
import 'package:my_project/domain/device.dart';
import 'package:my_project/domain/device_repository.dart';

class RemoteDeviceRepository implements DeviceRepository {
  RemoteDeviceRepository(this._api, this._cache);

  final ApiClient _api;
  final LocalCache _cache;

  @override
  Future<List<Device>> getDevices() async {
    try {
      final devices = devicesFromJson(await _api.get('/devices'));
      await _cache.saveDevices(devices);
      return devices;
    } on NetworkException {
      final devices = await _cache.getDevices();
      if (devices == null) {
        rethrow;
      }
      return devices;
    }
  }

  @override
  Future<void> addDevice(String name) async {
    await _api.post('/devices', {'name': name});
  }

  @override
  Future<void> updateDevice(Device device) async {
    await _api.put('/devices/${device.id}', device.toJson());
  }

  @override
  Future<void> deleteDevice(String id) async {
    await _api.delete('/devices/$id');
  }
}
