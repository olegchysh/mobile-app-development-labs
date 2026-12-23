import 'package:material_ui/material_ui.dart';
import 'package:my_project/mock_data.dart';
import 'package:my_project/widgets/app_button.dart';
import 'package:my_project/widgets/info_row.dart';
import 'package:my_project/widgets/page_body.dart';
import 'package:my_project/widgets/page_header.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Профіль')),
      body: PageBody(
        children: [
          const PageHeader(
            icon: Icons.account_circle,
            title: 'Степан Ткачишин',
            subtitle: 'stepan@example.com',
          ),
          const InfoRow(label: 'Теплиця', value: 'Томати'),
          InfoRow(label: 'Датчики', value: '${sensors.length}'),
          InfoRow(label: 'Пристрої', value: '${devices.length}'),
          AppButton(
            text: 'Вийти',
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/',
              (route) => false,
            ),
          ),
        ],
      ),
    );
  }
}
