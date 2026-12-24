import 'package:my_project/domain/device.dart';

sealed class DevicesState {
  const DevicesState();
}

class DevicesLoading extends DevicesState {
  const DevicesLoading();
}

class DevicesLoaded extends DevicesState {
  const DevicesLoaded(this.devices, {this.error});

  final List<Device> devices;
  final String? error;
}

class DevicesError extends DevicesState {
  const DevicesError(this.message);

  final String message;
}
