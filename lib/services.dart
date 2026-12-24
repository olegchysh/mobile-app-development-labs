import 'package:my_project/domain/auth_repository.dart';
import 'package:my_project/domain/device_repository.dart';
import 'package:my_project/domain/network_service.dart';
import 'package:my_project/domain/sensor_service.dart';

class Services {
  const Services({
    required this.auth,
    required this.devices,
    required this.sensors,
    required this.network,
  });

  final AuthRepository auth;
  final DeviceRepository devices;
  final SensorService sensors;
  final NetworkService network;
}
