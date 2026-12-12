# Technology stack

**Version:** 0.2 · 2026-12-05

## Selected

Flutter + Dart; Android primary, Windows additional development target. Shared code and local-first persistence. Flutter was selected for cross-platform development, custom graph rendering and potential later game integration.

## Proposed implementation dependencies

| Technology | Purpose | Stage |
|---|---|---|
| Flutter / Dart SDK | Application framework and language | PoC |
| Material 3 | UI components and theming | PoC |
| CustomPainter / CustomPaint | Canvas edges and graph background | PoC |
| InteractiveViewer / TransformationController | Pan, zoom and camera state | PoC |
| ChangeNotifier / ListenableBuilder | Feature state and UI updates | PoC |
| flutter_svg | Existing SVG icon rendering | PoC |
| dart:convert | JSON decoding and encoding | PoC |
| dart:io / path_provider | Writable local progress file | PoC |
| flutter_test | Unit and widget tests | PoC |
| SQLite | Later persistent data store | Later version; package TBD |
| Flame | Optional 2D Civilization engine | Deferred |

The approved decisions are in [technical_design.md](technical_design.md). Exact dependency versions, SDK constraints and Android minimum SDK are open until environment setup; verify against official documentation and the installed SDK. Do not add Riverpod, BLoC, backend, Firebase or Flame to the PoC. No extra state-management framework is approved.

## Environment setup checklist

- Windows: install Flutter SDK and add its `bin` to PATH; Dart is included. Use a writable installation location.
- Install Android Studio/Android SDK tooling, including required command-line tools, platform tools and an SDK platform compatible with the scaffold.
- Run `flutter --version`, `flutter doctor -v`, `flutter doctor --android-licenses` and `flutter devices` where applicable. Resolve relevant diagnostics. For a physical phone enable developer options and USB debugging; authorize the connection.
- Windows desktop builds additionally need Visual Studio with Desktop development with C++ (distinct from VS Code). This need not block initial Android-only checks.
- Use VS Code with Flutter/Dart extensions or Android Studio. Configure Codex separately. Initialize local Git if desired; no remote is required.

These are preparation steps, not completed installations. See [Flutter installation](https://docs.flutter.dev/get-started/install) and [Android Studio](https://developer.android.com/studio). This package contains no SDK binaries or generated Flutter scaffold. Linux/Web support and cross-device synchronization are not current deliverables; `dart:io` persistence requires a different implementation for Web.
