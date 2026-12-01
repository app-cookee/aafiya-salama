import 'production_env_config.dart';
import 'qa_env_config.dart';
import 'staging_env_config.dart';

enum Env { production, staging, qa }

abstract class EnvConfig {
  String get baseUrl;
  String get validToken;
  String get label;
}

class EnvConfiguration {
  static final EnvConfiguration _instance = EnvConfiguration._internal();
  EnvConfig? _config;

  factory EnvConfiguration() => _instance;

  EnvConfiguration._internal();

  void init(Env env, {Map<Env, EnvConfig>? overrides}) {
    final override = overrides?[env];
    if (override != null) {
      _config = override;
      return;
    }

    _config = switch (env) {
      Env.staging => StagingEnvironmentConfig(),
      Env.production => ProductionEnvironmentConfig(),
      Env.qa => QAEnvironmentConfig(),
    };
  }

  static EnvConfig get current {
    final config = _instance._config;
    if (config == null) {
      throw StateError(
        'EnvConfiguration has not been initialized. Call EnvConfiguration().init(...) in bootstrap().',
      );
    }
    return config;
  }
}
