import 'dart:io';
import 'dart:math';

// Only for running the server on your own computer. Cloud manages its own keys.
void main() {
  final random = Random.secure();
  String secret() => List.generate(
    32,
    (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();
  final server = Directory('campussaathi_server');
  if (!server.existsSync()) {
    throw StateError('Run dart tool/setup.dart from the campussaathi folder.');
  }
  final env = File('campussaathi_server/.env');
  final config = File('campussaathi_server/config/passwords.yaml');
  if (env.existsSync() && config.existsSync()) {
    print('Local configuration already exists. Keeping it unchanged.');
    return;
  }
  if (env.existsSync() || config.existsSync()) {
    throw StateError(
      'Local configuration is incomplete. Restore the missing file or match both database passwords manually.',
    );
  }
  final password = secret();
  env.writeAsStringSync('POSTGRES_PASSWORD=$password\n');
  config.writeAsStringSync('''
development:
  database: '$password'
  serviceSecret: '${secret()}'
test:
  database: '$password'
  serviceSecret: '${secret()}'
''');
  print('Local passwords generated. Both files are excluded from Git.');
}
