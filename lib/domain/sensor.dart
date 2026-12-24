import 'package:material_ui/material_ui.dart';

class Sensor {
  const Sensor(this.name, this.value, this.icon);

  final String name;
  final String value;
  final IconData icon;
}

const sensors = [
  Sensor('Температура', '24 °C', Icons.thermostat),
  Sensor('Вологість', '65 %', Icons.water_drop),
  Sensor('Ґрунт', '40 %', Icons.grass),
  Sensor('Освітлення', '820 лк', Icons.light_mode),
];
