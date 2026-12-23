import 'package:material_ui/material_ui.dart';
import 'package:my_project/data/local_auth_repository.dart';
import 'package:my_project/data/local_device_repository.dart';
import 'package:my_project/domain/auth_repository.dart';
import 'package:my_project/domain/device_repository.dart';
import 'package:my_project/ui/screens/login_screen.dart';
import 'package:my_project/ui/screens/main_screen.dart';
import 'package:my_project/ui/screens/registration_screen.dart';
import 'package:my_project/ui/screens/user_profile_screen.dart';

void main() {
  runApp(
    GreenhouseApp(
      authRepository: LocalAuthRepository(),
      deviceRepository: LocalDeviceRepository(),
    ),
  );
}

class GreenhouseApp extends StatelessWidget {
  const GreenhouseApp({
    required this.authRepository,
    required this.deviceRepository,
    super.key,
  });

  final AuthRepository authRepository;
  final DeviceRepository deviceRepository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Розумна теплиця',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      routes: {
        '/': (context) => LoginScreen(authRepository: authRepository),
        '/register': (context) =>
            RegistrationScreen(authRepository: authRepository),
        '/main': (context) => MainScreen(deviceRepository: deviceRepository),
        '/profile': (context) =>
            UserProfileScreen(authRepository: authRepository),
      },
    );
  }
}
