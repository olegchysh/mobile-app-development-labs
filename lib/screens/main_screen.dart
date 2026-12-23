import 'package:material_ui/material_ui.dart';
import 'package:my_project/mock_data.dart';
import 'package:my_project/widgets/device_tile.dart';
import 'package:my_project/widgets/section_title.dart';
import 'package:my_project/widgets/sensor_card.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Моя теплиця'),
        actions: [
          IconButton(
            tooltip: 'Профіль',
            icon: const Icon(Icons.account_circle),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SectionTitle('Датчики'),
            GridView.count(
              crossAxisCount: width > 600 ? 4 : 2,
              mainAxisExtent: 130,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (final sensor in sensors) SensorCard(sensor: sensor),
              ],
            ),
            const SectionTitle('Пристрої'),
            for (final device in devices) DeviceTile(device: device),
          ],
        ),
      ),
    );
  }
}
