abstract class NetworkService {
  Stream<bool> get onStatusChanged;

  Future<bool> isOnline();
}
