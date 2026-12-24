import 'package:material_ui/material_ui.dart';
import 'package:my_project/ui/widgets/offline_banner.dart';
import 'package:my_project/ui/widgets/section_title.dart';
import 'package:my_project/ui/widgets/sensor_grid.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({
    required this.isOnline,
    required this.temperature,
    required this.onAdd,
    required this.devices,
    super.key,
  });

  final bool isOnline;
  final String? temperature;
  final VoidCallback onAdd;
  final Widget devices;

  @override
  Widget build(BuildContext context) {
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
      floatingActionButton: FloatingActionButton(
        tooltip: 'Додати пристрій',
        onPressed: onAdd,
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (!isOnline) const OfflineBanner(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                children: [
                  const SectionTitle('Датчики'),
                  SensorGrid(temperature: temperature),
                  const SectionTitle('Пристрої'),
                  devices,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
