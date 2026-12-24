import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_project/injection.dart';
import 'package:my_project/logic/devices_cubit.dart';
import 'package:my_project/logic/network_cubit.dart';
import 'package:my_project/logic/sensor_cubit.dart';
import 'package:my_project/ui/widgets/main_layout.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<DevicesCubit>()..load()),
        BlocProvider(create: (context) => getIt<SensorCubit>()),
        BlocProvider(create: (context) => getIt<NetworkCubit>()),
      ],
      child: BlocListener<NetworkCubit, bool>(
        listenWhen: (previous, current) => previous != current,
        listener: (context, isOnline) {
          if (isOnline) {
            context.read<SensorCubit>().connect();
            context.read<DevicesCubit>().load();
          } else {
            context.read<SensorCubit>().disconnect();
          }
        },
        child: const MainLayout(),
      ),
    );
  }
}
