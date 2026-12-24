import 'dart:async';

import 'package:my_project/data/api_client.dart';
import 'package:my_project/data/local_cache.dart';
import 'package:my_project/data/remote_auth_repository.dart';
import 'package:my_project/data/remote_device_repository.dart';
import 'package:my_project/data/token_storage.dart';
import 'package:my_project/domain/network_service.dart';
import 'package:my_project/domain/sensor_service.dart';
import 'package:my_project/services.dart';

import 'fake_server.dart';

class FakeNetworkService implements NetworkService {
  final controller = StreamController<bool>.broadcast();
  bool online = true;

  @override
  Stream<bool> get onStatusChanged => controller.stream;

  @override
  Future<bool> isOnline() async => online;
}

class FakeSensorService implements SensorService {
  final controller = StreamController<String>.broadcast();

  @override
  Stream<String> get temperature => controller.stream;

  @override
  Future<void> connect() async {}

  @override
  void disconnect() {}
}

Services createServices({
  FakeNetworkService? network,
  FakeSensorService? sensors,
  FakeServer? server,
}) {
  final tokenStorage = TokenStorage();
  final cache = LocalCache();
  final api = ApiClient((server ?? FakeServer()).client, tokenStorage);

  return Services(
    auth: RemoteAuthRepository(api, cache, tokenStorage),
    devices: RemoteDeviceRepository(api, cache),
    sensors: sensors ?? FakeSensorService(),
    network: network ?? FakeNetworkService(),
  );
}
