import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/logic/devices_cubit.dart';
import 'package:my_project/logic/network_cubit.dart';
import 'package:my_project/logic/sensor_cubit.dart';
import 'package:my_project/ui/widgets/device_dialog.dart';
import 'package:my_project/ui/widgets/device_list.dart';
import 'package:my_project/ui/widgets/offline_banner.dart';
import 'package:my_project/ui/widgets/section_title.dart';
import 'package:my_project/ui/widgets/sensor_grid.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  Future<void> _addDevice(BuildContext context) async {
    final cubit = context.read<DevicesCubit>();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => const DeviceDialog(),
    );
    if (name != null) {
      await cubit.add(name);
    }
  }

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
        onPressed: () => _addDevice(context),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          children: [
            BlocBuilder<NetworkCubit, bool>(
              builder: (context, isOnline) {
                return isOnline ? const SizedBox() : const OfflineBanner();
              },
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                children: [
                  const SectionTitle('Датчики'),
                  BlocBuilder<SensorCubit, String?>(
                    builder: (context, temperature) {
                      return SensorGrid(temperature: temperature);
                    },
                  ),
                  const SectionTitle('Пристрої'),
                  const DeviceList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
