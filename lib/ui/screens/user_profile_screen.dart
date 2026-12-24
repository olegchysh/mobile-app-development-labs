import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/user.dart';
import 'package:my_project/services.dart';
import 'package:my_project/ui/widgets/app_button.dart';
import 'package:my_project/ui/widgets/info_row.dart';
import 'package:my_project/ui/widgets/logout_dialog.dart';
import 'package:my_project/ui/widgets/page_body.dart';
import 'package:my_project/ui/widgets/page_header.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({required this.services, super.key});

  final Services services;

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  User? _user;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = await widget.services.auth.getCurrentUser();
    if (mounted) {
      setState(() => _user = user);
    }
  }

  Future<void> _logout() async {
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const LogoutDialog(),
    );
    if (isConfirmed != true) {
      return;
    }

    await widget.services.auth.logout();
    if (mounted) {
      await Navigator.pushNamedAndRemoveUntil(
        context,
        '/login',
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _user;

    return Scaffold(
      appBar: AppBar(title: const Text('Профіль')),
      body: user == null
          ? const Center(child: CircularProgressIndicator())
          : PageBody(
              children: [
                PageHeader(
                  icon: Icons.account_circle,
                  title: user.name,
                  subtitle: user.email,
                ),
                const InfoRow(label: 'Теплиця', value: 'Томати'),
                AppButton(text: 'Вийти', onPressed: _logout),
              ],
            ),
    );
  }
}
