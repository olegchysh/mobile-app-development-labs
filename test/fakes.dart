import 'dart:async';

import 'package:my_project/domain/network_service.dart';
import 'package:my_project/domain/sensor_service.dart';
import 'package:my_project/injection.dart';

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

Future<void> setupFakes({
  FakeServer? server,
  FakeSensorService? sensors,
  FakeNetworkService? network,
}) async {
  await getIt.reset();
  setupDependencies(
    client: (server ?? FakeServer()).client,
    sensors: sensors ?? FakeSensorService(),
    network: network ?? FakeNetworkService(),
  );
}
