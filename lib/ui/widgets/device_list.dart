import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/device.dart';
import 'package:my_project/logic/devices_cubit.dart';
import 'package:my_project/logic/devices_state.dart';
import 'package:my_project/ui/widgets/device_dialog.dart';
import 'package:my_project/ui/widgets/device_tile.dart';
import 'package:my_project/ui/widgets/show_message.dart';

class DeviceList extends StatelessWidget {
  const DeviceList({super.key});

  Future<void> _editDevice(BuildContext context, Device device) async {
    final cubit = context.read<DevicesCubit>();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => DeviceDialog(name: device.name),
    );
    if (name != null) {
      await cubit.edit(device.copyWith(name: name));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DevicesCubit, DevicesState>(
      listener: (context, state) {
        if (state case DevicesLoaded(:final error?)) {
          showMessage(context, error);
        }
      },
      builder: (context, state) {
        return switch (state) {
          DevicesLoading() => const Center(child: CircularProgressIndicator()),
          DevicesError(:final message) => Text(
            message,
            textAlign: TextAlign.center,
          ),
          DevicesLoaded(:final devices) => _buildList(context, devices),
        };
      },
    );
  }

  Widget _buildList(BuildContext context, List<Device> devices) {
    if (devices.isEmpty) {
      return const Text('Пристроїв ще немає', textAlign: TextAlign.center);
    }

    final cubit = context.read<DevicesCubit>();
    return Column(
      children: [
        for (final device in devices)
          DeviceTile(
            device: device,
            onToggle: (value) => cubit.edit(device.copyWith(isOn: value)),
            onEdit: () => _editDevice(context, device),
            onDelete: () => cubit.delete(device.id),
          ),
      ],
    );
  }
}
