---
id: "001"
title: "Align Flow repository with Agenticway standards"
type: "refactor"
status: "in-progress"
created_at: "2026-12-19"
updated_at: "2026-12-19"
---

# [Refactor] Align Flow repository with Agenticway standards

## Description
Bring Flow in line with Agenticway engineering standards: remove the prohibited GitHub Actions workflow, make build/test scripts self-contained and strict, stop tracking build artifacts, provide English canonical documentation, and modularize oversized Dart source files where structure permits.

## Acceptance Criteria
- [ ] TSKDD task tracking initialized and committed before code edits
- [ ] GitHub Actions workflow removed; `build_apk.sh` performs local Android scaffolding, branding, manifest permissions, and APK build without pushing or triggering CI
- [ ] `test.sh`, `deploy.sh`, `redeploy.sh`, `runapp.sh` fail fast with clear messages; shell syntax verified
- [ ] `flow.apk` untracked and build artifacts ignored
- [ ] README rewritten in English with accurate local build, test, and architecture documentation
- [ ] Oversized Dart files decomposed using Dart `part` files at top-level declaration boundaries with structural validation
- [ ] Task closed with a task-bound commit on `devv`

## Context / Notes
- Target files: `.github/workflows/build-apk.yml`, `build_apk.sh`, `deploy.sh`, `redeploy.sh`, `runapp.sh`, `test.sh`, `.gitignore`, `README.md`, `lib/**`
- Dependencies: Flutter/Dart SDK is not installed on this host; script and structural checks are used as evidence, Flutter runtime tests remain environment-dependent
- Repository-targeted UI language is Indonesian (IDR formatting, Indonesian NLP parser and receipt presets); code identifiers, commits, and documentation are English
