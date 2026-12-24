import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_project/domain/sensor_service.dart';

class SensorCubit extends Cubit<String?> {
  SensorCubit(this._service) : super(null) {
    _subscription = _service.temperature.listen(emit);
    connect();
  }

  final SensorService _service;
  late final StreamSubscription<String> _subscription;

  Future<void> connect() => _service.connect();

  void disconnect() => _service.disconnect();

  @override
  Future<void> close() async {
    await _subscription.cancel();
    _service.disconnect();
    return super.close();
  }
}
