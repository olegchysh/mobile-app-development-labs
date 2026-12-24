import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/logic/auth_cubit.dart';
import 'package:my_project/logic/auth_state.dart';
import 'package:my_project/ui/widgets/app_button.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({required this.text, required this.onPressed, super.key});

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return AppButton(
          text: text,
          isLoading: state.isLoading,
          onPressed: onPressed,
        );
      },
    );
  }
}
