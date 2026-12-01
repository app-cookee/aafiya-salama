import 'env_config.dart';

class ProductionEnvironmentConfig implements EnvConfig {
  @override
  String get baseUrl => 'https://api.example.com/api';

  @override
  String get validToken => '';

  @override
  String get label => 'PROD';
}
