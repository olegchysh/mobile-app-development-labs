class Device {
  const Device({required this.id, required this.name, this.isOn = false});

  factory Device.fromJson(Map<String, dynamic> json) {
    return Device(
      id: json['id'] as String,
      name: json['name'] as String,
      isOn: json['isOn'] as bool,
    );
  }

  final String id;
  final String name;
  final bool isOn;

  Device copyWith({String? name, bool? isOn}) {
    return Device(id: id, name: name ?? this.name, isOn: isOn ?? this.isOn);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'isOn': isOn};
}

List<Device> devicesFromJson(dynamic json) {
  return [
    for (final item in json as List<dynamic>)
      Device.fromJson(item as Map<String, dynamic>),
  ];
}
