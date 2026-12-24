import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_project/domain/app_exception.dart';
import 'package:my_project/domain/device.dart';
import 'package:my_project/domain/device_repository.dart';
import 'package:my_project/logic/devices_state.dart';

class DevicesCubit extends Cubit<DevicesState> {
  DevicesCubit(this._repository) : super(const DevicesLoading());

  final DeviceRepository _repository;

  Future<void> load() async {
    try {
      _update(DevicesLoaded(await _repository.getDevices()));
    } on AppException catch (error) {
      _update(DevicesError(error.message));
    }
  }

  Future<void> add(String name) => _change(_repository.addDevice(name));

  Future<void> edit(Device device) => _change(_repository.updateDevice(device));

  Future<void> delete(String id) => _change(_repository.deleteDevice(id));

  Future<void> _change(Future<void> action) async {
    final current = state;
    try {
      await action;
      await load();
    } on AppException catch (error) {
      if (current is DevicesLoaded) {
        _update(DevicesLoaded(current.devices, error: error.message));
      } else {
        _update(DevicesError(error.message));
      }
    }
  }

  void _update(DevicesState newState) {
    if (!isClosed) {
      emit(newState);
    }
  }
}
