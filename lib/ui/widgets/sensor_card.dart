import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/sensor.dart';

class SensorCard extends StatelessWidget {
  const SensorCard({required this.sensor, super.key});

  final Sensor sensor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(sensor.icon, size: 32, color: theme.colorScheme.primary),
          const SizedBox(height: 8),
          Text(sensor.value, style: theme.textTheme.titleLarge),
          Text(sensor.name, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
