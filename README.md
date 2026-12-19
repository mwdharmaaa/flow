# Flow - Personal Finance & Expense Tracker (Flutter Native)

Flow is a modern offline-first personal finance tracker built with Flutter and Dart. All data stays on the device through local storage with zero login and no backend server. End-user UI copy and natural-language parsers target Indonesian users (IDR formatting, Indonesian transaction phrases, and Indonesian receipt presets); source code, scripts, commits, and documentation are English.

---

## Key Features

1. **Zero Login**
   - No registration form, email, password, or cloud authentication.
   - The app opens directly to the main finance dashboard on launch.

2. **No Paywall, All Features Open**
   - Unlimited multi-wallet accounts (cash, banks, e-wallets, savings).
   - Automatic balance transfers between accounts.
   - Unlimited monthly category budgets.
   - Cash-flow analytics and spending distribution visualizations.
   - Debt and receivable tracking with instant settlement.
   - Recurring bills and subscriptions.

3. **Receipt OCR Scanner**
   - Scan shopping receipts and extract merchant, line items, VAT, and total expense.
   - Indonesian retail receipt presets (Indomaret, Alfamart, Kopi Kenangan, Restoran Padang) and a receipt text parser.

4. **Hands-Free Voice Interaction**
   - Voice input records expenses by speech with a waveform visualizer.
   - Voice output uses TTS feedback to confirm transactions and receipt totals.

5. **Native Skia / Impeller Performance**
   - Native 60/120 FPS rendering with no WebView.
   - No white-screen or asset-loading lag.

---

## Requirements

- Flutter SDK 3.27 or newer with Dart 3.x
- Android toolchain (Android SDK and Java 17) for APK builds
- Chrome for web development runs
- Python 3 available in PATH for `./build_apk.sh` manifest configuration

---

## Running Locally

```bash
./runapp.sh
```

Or manually:

```bash
flutter pub get
flutter run
```

---

## Testing

```bash
./test.sh
```

The runner resolves dependencies, runs `flutter analyze --no-fatal-infos --no-fatal-warnings`, and executes the `flutter test` unit suite. Analyzer errors and test failures stop the script with a non-zero exit code.

---

## Building the Android APK

```bash
./build_apk.sh
```

The script is fully local and self-contained:

- Scaffolds the generated `android/` project skeleton when it is absent (`flutter create . --org com.flow --project-name flow --platforms=android`).
- Applies the Flow launcher icon from `web/icons/Icon-192.png` to Android mipmap resources.
- Injects microphone, network, and Bluetooth permissions plus the `RecognitionService` query into `AndroidManifest.xml`.
- Resolves dependencies and builds the release APK with a universal fallback when split-per-ABI fails.
- Copies the final APK to `build-output/flow.apk`.

Other single-enter scripts:

```bash
./deploy.sh     # Resolve dependencies and build the release APK
./redeploy.sh   # Remove build/ and run deploy.sh again
```

Generated artifacts (`build/`, `build-output/`, `*.apk`, `android/`, `.dart_tool/`) are git ignored.

---

## Project Structure

```text
lib/
├── main.dart                  # App entry, theme, and main scaffold
├── core/
│   ├── formatters/            # Currency and numeric input formatters
│   ├── parsers/               # Indonesian number, NLP, voice, and receipt parsers
│   ├── seed/                  # Initial categories and demo data
│   ├── services/              # Camera, speech, and voice services
│   ├── theme/                 # Material themes and palettes
│   └── widgets/               # Shared visual components
├── features/                  # Feature-sliced screens, modals, and widgets
│   ├── accounts/              # Wallet management
│   ├── analytics/             # Charts and financial insights
│   ├── budgets/               # Category budgets
│   ├── chat/                  # Assistant chat modal
│   ├── dashboard/             # Home hero, summary, and month picker
│   ├── debts/                 # Debts and receivables
│   ├── goals/                 # Savings goals
│   ├── receipt/               # Receipt scanning and OCR UI
│   ├── recurring/             # Recurring bills
│   ├── transactions/          # Transaction entry, category picker, and cards
│   └── voice/                 # Voice assistant modal and visualizer
├── models/                    # Local data models
├── state/                     # Offline-first application state
└── widgets/                   # Layout widgets (header, navigation)
test/                          # Formatting, parser, model, theme, and state tests
tasks/                         # Local Task-Driven Development records (TSKDD)
web/                           # Web shell, manifest, and branding icons
```

---

## Offline Privacy

Flow stores all financial records locally on the device. Nothing is sent to a remote server, and no account credentials are collected.
