import 'env_config.dart';

class QAEnvironmentConfig implements EnvConfig {
  @override
  String get baseUrl => 'https://qa-api.example.com/api';

  @override
  String get validToken => '';

  @override
  String get label => 'QA';
}
