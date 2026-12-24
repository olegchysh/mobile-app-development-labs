import 'package:material_ui/material_ui.dart';
import 'package:my_project/domain/sensor.dart';
import 'package:my_project/ui/widgets/sensor_card.dart';

class SensorGrid extends StatelessWidget {
  const SensorGrid({required this.temperature, super.key});

  final String? temperature;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return GridView.count(
      crossAxisCount: width > 600 ? 4 : 2,
      mainAxisExtent: 130,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        SensorCard(
          sensor: Sensor(
            'Температура',
            temperature == null ? '...' : '$temperature °C',
            Icons.thermostat,
          ),
        ),
        for (final sensor in sensors) SensorCard(sensor: sensor),
      ],
    );
  }
}
