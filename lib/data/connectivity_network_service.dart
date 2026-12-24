import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:my_project/domain/network_service.dart';

class ConnectivityNetworkService implements NetworkService {
  final _connectivity = Connectivity();

  @override
  Stream<bool> get onStatusChanged {
    return _connectivity.onConnectivityChanged.map(_hasConnection);
  }

  @override
  Future<bool> isOnline() async {
    return _hasConnection(await _connectivity.checkConnectivity());
  }

  bool _hasConnection(List<ConnectivityResult> results) {
    return results.any((result) => result != ConnectivityResult.none);
  }
}
