# CampusSaathi · Phase 2

Find a water filter or washroom, flag a fault and follow the fix. A shared campus demo for the Campus & Community track.

The six locations and directions are fictional. There are no official notifications. The public Demo desk simulates maintenance. Anyone with the link can close a sample report. Use fictional examples only. This build starts with a separate PostgreSQL database and leaves earlier Python files and records alone.

## Launch from Windows in VS Code

1. Copy the inner **campussaathi** folder into your existing **campus-saathi** Git repository. You should see `campus-saathi\campussaathi\pubspec.yaml` alongside the three project subfolders. Keep the existing Python files at the repository level.
2. Install the [Flutter SDK with VS Code](https://docs.flutter.dev/install/with-vs-code) and Git for Windows if needed. Flutter includes Dart. Select **Add SDK to PATH** and reopen VS Code. No Android emulator is needed for Flutter web. This project already exists, so skip the create-project step.
3. Open PowerShell at the Git repository root. Run each line in order and stop if a command fails.

```powershell
Set-Location .\campussaathi
flutter --version
dart --version
dart pub global activate serverpod_cli 4.2.0
$env:Path = "$env:LOCALAPPDATA\Pub\Cache\bin;$env:Path"
serverpod version
flutter pub get
serverpod cloud auth login
```

Use the same account as the [campussaathi console](https://console.serverpod.dev/project/campussaathi/deployments). Check that the project has its managed PostgreSQL database enabled. If a billing prompt appears, check the event credits with the organisers before accepting a charge. The PATH line is for the current terminal with the default Windows Pub cache. If you set PUB_CACHE yourself, add its bin folder instead.

From this same directory, start the first deployment.

```powershell
serverpod cloud launch
```

- Pick the existing project **campussaathi**. Keep the automatic `serverpod generate` and `serverpod run flutter_build` steps. The launch command links the project and creates Cloud configuration. The included migration creates the tables on deployment.
- You don't need to transfer local passwords. The server supplies the public API address to Flutter at runtime via `/assets/assets/config.json`. Cloud manages its own server configuration and database credentials.
- Wait for **Rollout successful**. Open the **Web** address printed in the terminal, expected to be `https://campussaathi.serverpod.space/`. Check it in a private window or on your phone. Use the working Web URL for the event submission QR. The API, project console, and localhost addresses are for development.
- For future changes use `serverpod cloud deploy` in the linked project. A Git push updates your repository separately. Changes to the older Python app do not update this Flutter build.

## Record your checkpoint

From the **campussaathi** subfolder inside your repository, review what will be committed. Keep the generated client and migration. The untracked local password files and the built web bundle are ignored by Git. The deploy command builds the web bundle again.

```powershell
git status --short
git add -- .
git diff --cached --stat
git commit -m "Build CampusSaathi Phase 2 with Flutter, Serverpod and shared issue tracking"
git push
```

Check any previously staged work before committing. Never add the ZIP, .env or passwords.yaml. Follow the event's checkpoint schedule.

## Run locally with Docker Desktop

Only needed for a local database. Start Docker Desktop, then run these commands from the folder containing this README.

```powershell
flutter pub get
dart tool/setup.dart
Set-Location .\campussaathi_server
docker compose up --build --detach
dart bin/main.dart --apply-migrations
```

Open [localhost on port 8082](http://localhost:8082/). The ZIP includes a built web app. After a fresh Git clone or a UI change, run `serverpod run flutter_build` in the server folder before starting the server. To develop interactively, leave the server running and open a second terminal in the Flutter folder, then run `flutter run -d chrome`. PostgreSQL uses port 8090 and the local API uses 8080. Redis is available in the local Compose stack, but this version stores all reports in PostgreSQL.

Stop the server with Ctrl+C, then run `docker compose down` from the server folder when finished. Keep the named database volume if you want local reports to persist.

## Demo in one minute

1. In **Facilities**, open Lecture Hall A's W01 filter. Show the fictional directions.
2. Report a leaking tap at **0.50 L/min**. At that assumed constant rate, one hour would cost 30 litres. The counter estimates loss from the report time. It does not read a physical sensor.
3. Open the same app in a second browser session. Confirm the report with **I see this too**. The first window will refresh after about three seconds. The facility card lists alternatives with no open reports.
4. Use **Demo desk** to mark the leak fixed. Check the resolved record on Pulse and show that the estimate has stopped.

A short pitch you can adapt

> A directions app can point to a water filter, but it may not tell you the tap is leaking. CampusSaathi lets students flag the fault, see another option and follow the fix. One report is shared across students, so the same leak doesn't fill the board with duplicates.

## Explain the code

| File or folder | What to explain |
| --- | --- |
| campussaathi_flutter/lib/main.dart | Flutter displays the screens and asks the server for updates every three seconds. |
| campussaathi_flutter/lib/report.dart | Students choose a facility and fault, with an estimated rate for leaks. |
| campussaathi_flutter/lib/pulse.dart | Loss in litres equals flow in L/min multiplied by elapsed minutes. Closure freezes the estimate. |
| campussaathi_flutter/lib/facilities.dart | Filters the sample directory and suggests alternatives based on open reports. |
| campussaathi_server/lib/src/places.dart | Stores the six fictional locations and allowed problem types. |
| campussaathi_server/lib/src/endpoints/campus_endpoint.dart | Serverpod validates input, ranks urgency and handles confirmations and closure. |
| campussaathi_server/lib/src/models and migrations | PostgreSQL enforces one open report per facility and fault type, and one confirmation per report and session. |
| campussaathi_client/lib | Generated Dart functions that connect the Flutter screens to the server. |

Leaks and water outages are high priority immediately. Other reports become high priority after three additional confirmations or one hour. Each session gets a random identifier. A fresh page load can start a new session, so counts do not represent verified students. No student login, location tracking, staff messaging or real maintenance access is included. A campus rollout would need permission to publish locations, authenticated staff roles, abuse controls and retention limits.

## Checks and updates

Run `dart test/priority_test.dart` inside the server folder to check priorities. On a clean local development database with the server running, `dart bin/smoke.dart` inside the client folder runs 15 API checks and leaves two closed W01 demo records. Use it only if W01 has no open leak.

After editing a model or endpoint signature, run `serverpod generate` from the server folder. After changing stored fields, also run `serverpod create-migration` and inspect the migration. These files are already included for this version.

If the web page is missing, run `serverpod run flutter_build` from the server folder and check `web/app/index.html`. After linking, `serverpod cloud deploy --wet-run --show-files` previews the deployment files. If Cloud build fails, run `serverpod cloud build log`. If the page appears but the board is offline, check the Cloud database, logs, and the deployed web address followed by `assets/assets/config.json`. The hosted API address should use HTTPS.

Tested locally on Linux with Flutter 3.50.4, Dart 3.14 and Serverpod 4.2.0. The Windows commands and deployment require your own PC and Cloud account. The ZIP includes Flutter web output for a local preview and the original Flutter, Serverpod and generated client source. The source depends on the Flutter SDK and the packages in pubspec.lock.

[Participant guide](https://docs.google.com/document/d/1PbFO8YDdGM1HSUzur6831WANgxz9QVpie_fuHGJs4mM/edit?usp=sharing) · [Serverpod CLI login](https://docs.serverpod.dev/cloud/getting-started/installation) · [Launch instructions](https://docs.serverpod.dev/cloud/getting-started/launch) · [Deployments](https://docs.serverpod.dev/cloud/concepts/deployments)
