import 'dart:io';
import 'src/generated/serverpod.dart';
import 'src/app_config_route.dart';

Future<void> run(List<String> args) async {
  final pod = Serverpod(args);
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/assets/assets/config.json',
  );
  if (File('web/app/index.html').existsSync()) {
    pod.webServer.addRoute(
      FlutterRoute(Directory('web/app'), enableWasmHeaders: false),
      '/',
    );
  } else {
    stdout.writeln(
      "Run serverpod run flutter_build and restart the server to serve the web UI.",
    );
  }
  await pod.start();
}
