import 'dart:async';

import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';
import 'package:my_project/domain/sensor_service.dart';

class MqttSensorService implements SensorService {
  static const _broker = 'broker.hivemq.com';
  static const _topic = 'kb403/greenhouse/temperature';

  final _temperature = StreamController<String>.broadcast();
  MqttServerClient? _client;
  Timer? _retryTimer;
  StreamSubscription<List<MqttReceivedMessage<MqttMessage>>>? _subscription;

  @override
  Stream<String> get temperature => _temperature.stream;

  @override
  Future<void> connect() async {
    disconnect();
    final client = _createClient();
    _client = client;

    try {
      await client.connect();
      if (_client != client) {
        client.disconnect();
        return;
      }
      client.subscribe(_topic, MqttQos.atMostOnce);
      _subscription = client.updates?.listen(_onMessage);
    } on Exception {
      client.disconnect();
      if (_client == client) {
        _retryTimer = Timer(const Duration(seconds: 5), connect);
      }
    }
  }

  MqttServerClient _createClient() {
    final id = 'greenhouse_${DateTime.now().millisecondsSinceEpoch}';
    return MqttServerClient(_broker, id)
      ..keepAlivePeriod = 20
      ..autoReconnect = true
      ..connectionMessage = MqttConnectMessage()
          .withClientIdentifier(id)
          .startClean();
  }

  void _onMessage(List<MqttReceivedMessage<MqttMessage>> messages) {
    final message = messages.first.payload as MqttPublishMessage;
    final text = MqttPublishPayload.bytesToStringAsString(
      message.payload.message,
    );
    if (double.tryParse(text) != null) {
      _temperature.add(text);
    }
  }

  @override
  void disconnect() {
    _retryTimer?.cancel();
    _subscription?.cancel();
    _subscription = null;
    _client?.disconnect();
    _client = null;
  }
}
