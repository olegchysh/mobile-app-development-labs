import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_project/domain/network_service.dart';

class NetworkCubit extends Cubit<bool> {
  NetworkCubit(this._service) : super(true) {
    _subscription = _service.onStatusChanged.listen(emit);
    _check();
  }

  final NetworkService _service;
  late final StreamSubscription<bool> _subscription;

  Future<void> _check() async {
    final isOnline = await _service.isOnline();
    if (!isClosed) {
      emit(isOnline);
    }
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
