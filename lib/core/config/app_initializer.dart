import 'package:hospedale_provider_app/core/config/config.dart';

abstract class ApplicationConfig extends Config {}

class AppInitializer {
  AppInitializer(this._applicationConfig);

  final ApplicationConfig _applicationConfig;

  Future<void> init() async {
    await _applicationConfig.config();
  }
}
