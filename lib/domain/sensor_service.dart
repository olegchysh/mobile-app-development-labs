abstract class SensorService {
  Stream<String> get temperature;

  Future<void> connect();

  void disconnect();
}
