import 'dart:async';

import 'package:my_project/data/local_auth_repository.dart';
import 'package:my_project/data/local_device_repository.dart';
import 'package:my_project/domain/network_service.dart';
import 'package:my_project/domain/sensor_service.dart';
import 'package:my_project/services.dart';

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
}) {
  return Services(
    auth: LocalAuthRepository(),
    devices: LocalDeviceRepository(),
    sensors: sensors ?? FakeSensorService(),
    network: network ?? FakeNetworkService(),
  );
}
