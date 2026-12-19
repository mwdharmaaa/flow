---
id: "001"
title: "Align Flow repository with Agenticway standards"
type: "refactor"
status: "done"
created_at: "2026-12-19"
updated_at: "2026-12-19"
---

# [Refactor] Align Flow repository with Agenticway standards

## Description
Bring Flow in line with Agenticway engineering standards: remove the prohibited GitHub Actions workflow, make build/test scripts self-contained and strict, stop tracking build artifacts, provide English canonical documentation, and modularize oversized Dart source files where structure permits.

## Acceptance Criteria
- [x] TSKDD task tracking initialized and committed before code edits
- [x] GitHub Actions workflow removed; `build_apk.sh` performs local Android scaffolding, branding, manifest permissions, and APK build without pushing or triggering CI
- [x] `test.sh`, `deploy.sh`, `redeploy.sh`, `runapp.sh` fail fast with clear messages; shell syntax verified
- [x] `flow.apk` untracked and build artifacts ignored
- [x] README rewritten in English with accurate local build, test, and architecture documentation
- [x] Oversized Dart files decomposed using Dart `part` files and extensions at declaration boundaries; all 154 Dart files parse cleanly with Dart 3.14.3 formatter; part graph and parser smoke checks green
- [x] Task closed with a task-bound commit on `devv`

## Context / Notes
- Target files: `.github/workflows/build-apk.yml`, `build_apk.sh`, `deploy.sh`, `redeploy.sh`, `runapp.sh`, `test.sh`, `.gitignore`, `README.md`, `lib/**`
- Dependencies: Flutter/Dart SDK is not installed on this host; standalone Dart 3.14.3 was used for syntax validation and pure-Dart parser smoke tests
- Verification evidence:
  - `check_dart_syntax_fast.py`: 154 Dart files, 0 parse failures
  - `verify_parts_graph.py`: 28 libraries with parts, 60 part files, 0 graph/extension issues
  - `flow_parser_smoke.dart`: standalone Dart VM smoke assertions for `VoiceCommandParser` and `NlpTransactionParser` passed
  - `bash -n` passed for all five Flow scripts; scripts fail fast with exit 1 when Flutter is missing
  - Emoji/em dash/mojibake scan clean
  - Fixed pre-existing Dart syntax error in `lib/features/debts/debts_screen.dart` (missing closing parenthesis for `Scaffold`)
- Residual note: 17 Dart files remain above the ~150-line guideline, dominated by single large `build` methods or static theme tables (for example `dashboard_summary.dart`, `app_theme.dart`, `analytics_screen.dart`, `voice_assistant_modal_part2.dart`, `voice_assistant_modal_part4.dart`). The 33 originally oversized files were decomposed where declaration boundaries permitted; deeper widget-tree extraction requires a Flutter toolchain for analyzer/test verification and was left as follow-up rather than shipping unverified UI rewrites.
