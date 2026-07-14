import 'package:get_it/get_it.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.config.dart';
import 'package:injectable/injectable.dart';

final di = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async => di.init();
