import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:my_project/data/api_client.dart';
import 'package:my_project/data/connectivity_network_service.dart';
import 'package:my_project/data/local_cache.dart';
import 'package:my_project/data/mqtt_sensor_service.dart';
import 'package:my_project/data/remote_auth_repository.dart';
import 'package:my_project/data/remote_device_repository.dart';
import 'package:my_project/data/token_storage.dart';
import 'package:my_project/domain/auth_repository.dart';
import 'package:my_project/domain/device_repository.dart';
import 'package:my_project/domain/network_service.dart';
import 'package:my_project/domain/sensor_service.dart';
import 'package:my_project/logic/auth_cubit.dart';
import 'package:my_project/logic/devices_cubit.dart';
import 'package:my_project/logic/network_cubit.dart';
import 'package:my_project/logic/sensor_cubit.dart';

final getIt = GetIt.instance;

void setupDependencies({
  http.Client? client,
  SensorService? sensors,
  NetworkService? network,
}) {
  getIt
    ..registerSingleton<TokenStorage>(TokenStorage())
    ..registerSingleton<LocalCache>(LocalCache())
    ..registerSingleton<ApiClient>(
      ApiClient(client ?? http.Client(), getIt<TokenStorage>()),
    )
    ..registerSingleton<AuthRepository>(
      RemoteAuthRepository(
        getIt<ApiClient>(),
        getIt<LocalCache>(),
        getIt<TokenStorage>(),
      ),
    )
    ..registerSingleton<DeviceRepository>(
      RemoteDeviceRepository(getIt<ApiClient>(), getIt<LocalCache>()),
    )
    ..registerSingleton<SensorService>(sensors ?? MqttSensorService())
    ..registerSingleton<NetworkService>(network ?? ConnectivityNetworkService())
    ..registerFactory<AuthCubit>(
      () => AuthCubit(getIt<AuthRepository>(), getIt<NetworkService>()),
    )
    ..registerFactory<DevicesCubit>(
      () => DevicesCubit(getIt<DeviceRepository>()),
    )
    ..registerFactory<NetworkCubit>(() => NetworkCubit(getIt<NetworkService>()))
    ..registerFactory<SensorCubit>(() => SensorCubit(getIt<SensorService>()));
}
