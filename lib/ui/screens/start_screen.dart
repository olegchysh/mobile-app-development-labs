import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/logic/auth_cubit.dart';
import 'package:my_project/logic/auth_state.dart';
import 'package:my_project/ui/screens/login_screen.dart';
import 'package:my_project/ui/screens/main_screen.dart';
import 'package:my_project/ui/widgets/show_message.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        final error = state.error;
        if (error != null) {
          showMessage(context, error);
        } else if (!state.isLoading) {
          Navigator.popUntil(context, (route) => route.isFirst);
        }
      },
      builder: (context, state) {
        return state.user == null ? const LoginScreen() : const MainScreen();
      },
    );
  }
}
