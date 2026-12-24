import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:my_project/data/api_client.dart';
import 'package:my_project/data/connectivity_network_service.dart';
import 'package:my_project/data/local_cache.dart';
import 'package:my_project/data/mqtt_sensor_service.dart';
import 'package:my_project/data/remote_auth_repository.dart';
import 'package:my_project/data/remote_device_repository.dart';
import 'package:my_project/data/token_storage.dart';
import 'package:my_project/services.dart';
import 'package:my_project/ui/screens/login_screen.dart';
import 'package:my_project/ui/screens/main_screen.dart';
import 'package:my_project/ui/screens/registration_screen.dart';
import 'package:my_project/ui/screens/user_profile_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final tokenStorage = TokenStorage();
  final cache = LocalCache();
  final api = ApiClient(http.Client(), tokenStorage);
  final services = Services(
    auth: RemoteAuthRepository(api, cache, tokenStorage),
    devices: RemoteDeviceRepository(api, cache),
    sensors: MqttSensorService(),
    network: ConnectivityNetworkService(),
  );
  final user = await services.auth.getCurrentUser();

  runApp(GreenhouseApp(services: services, isLoggedIn: user != null));
}

class GreenhouseApp extends StatelessWidget {
  const GreenhouseApp({
    required this.services,
    required this.isLoggedIn,
    super.key,
  });

  final Services services;
  final bool isLoggedIn;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Розумна теплиця',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: isLoggedIn
          ? MainScreen(services: services)
          : LoginScreen(services: services),
      routes: {
        '/login': (context) => LoginScreen(services: services),
        '/register': (context) => RegistrationScreen(services: services),
        '/main': (context) => MainScreen(services: services),
        '/profile': (context) => UserProfileScreen(services: services),
      },
    );
  }
}
