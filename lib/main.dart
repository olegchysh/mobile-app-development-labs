import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/injection.dart';
import 'package:my_project/logic/auth_cubit.dart';
import 'package:my_project/ui/screens/registration_screen.dart';
import 'package:my_project/ui/screens/start_screen.dart';
import 'package:my_project/ui/screens/user_profile_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  setupDependencies();
  final authCubit = getIt<AuthCubit>();
  await authCubit.restoreSession();

  runApp(GreenhouseApp(authCubit: authCubit));
}

class GreenhouseApp extends StatelessWidget {
  const GreenhouseApp({required this.authCubit, super.key});

  final AuthCubit authCubit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: authCubit,
      child: MaterialApp(
        title: 'Розумна теплиця',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        ),
        home: const StartScreen(),
        routes: {
          '/register': (context) => const RegistrationScreen(),
          '/profile': (context) => const UserProfileScreen(),
        },
      ),
    );
  }
}
