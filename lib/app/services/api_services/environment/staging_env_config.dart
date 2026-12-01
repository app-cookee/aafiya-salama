import 'env_config.dart';

class StagingEnvironmentConfig implements EnvConfig {
  @override
  String get baseUrl => 'https://staging-api.example.com/api';

  @override
  String get validToken => '';

  @override
  String get label => 'STAGING';
}
