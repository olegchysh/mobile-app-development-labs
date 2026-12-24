import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/logic/auth_cubit.dart';
import 'package:my_project/logic/auth_state.dart';
import 'package:my_project/ui/widgets/app_button.dart';
import 'package:my_project/ui/widgets/flashlight_secret.dart';
import 'package:my_project/ui/widgets/info_row.dart';
import 'package:my_project/ui/widgets/logout_dialog.dart';
import 'package:my_project/ui/widgets/page_body.dart';
import 'package:my_project/ui/widgets/page_header.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final cubit = context.read<AuthCubit>();
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const LogoutDialog(),
    );
    if (isConfirmed ?? false) {
      await cubit.logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Профіль')),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          return PageBody(
            children: [
              FlashlightSecret(
                child: PageHeader(
                  icon: Icons.account_circle,
                  title: state.user?.name ?? '',
                  subtitle: state.user?.email ?? '',
                ),
              ),
              const InfoRow(label: 'Теплиця', value: 'Томати'),
              AppButton(text: 'Вийти', onPressed: () => _logout(context)),
            ],
          );
        },
      ),
    );
  }
}
