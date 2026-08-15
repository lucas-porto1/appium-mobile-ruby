# Appium Mobile — Ruby Reference

[![CI](https://github.com/lucas-porto1/appium-mobile-ruby/actions/workflows/mobile-tests.yml/badge.svg?branch=main)](https://github.com/lucas-porto1/appium-mobile-ruby/actions/workflows/mobile-tests.yml)

_Part of [Lucas Porto's QA Automation Reference Collection](https://github.com/lucas-porto1): QA-first templates built for readability, reproducibility, and sustainable maintenance._

A reusable Android mobile test automation template built with Ruby, Appium, Cucumber, and the Screen Object pattern. The project keeps feature files readable for QA and business collaboration while isolating selectors and mobile interactions from test scenarios.

## Design principles

- Keep feature files focused on behavior and business language.
- Keep selectors and reusable interactions inside Screen Objects.
- Keep driver lifecycle and shared hooks outside step definitions.
- Wait for observable application state instead of using fixed sleeps.
- Read device, application, and timeout values from `.env`.
- Run sequentially when only one emulator is available.
- Preserve failure evidence without hiding flaky behavior.

## What this template demonstrates

- Native Android automation with Appium and UiAutomator2
- Behavior-driven scenarios written in Gherkin
- Screen Objects for selectors and mobile actions
- Explicit waits instead of fixed sleeps
- Environment-based configuration with a local `.env` file
- Automatic download and SHA-256 validation of the demo application
- Screenshots, page source, HTML, Cucumber message, and JUnit reports
- Android emulator execution in GitHub Actions
- Semiannual dependency maintenance with Dependabot

## Project structure

```text
.
├── .github/                  # CI workflow and Dependabot configuration
├── config/                   # Environment configuration
├── driver/                   # Appium driver creation
├── features/
│   ├── step_definitions/     # Automation behind the Gherkin steps
│   ├── support/              # Cucumber world, setup, teardown, and artifacts
│   └── *.feature             # Business-readable mobile scenarios
├── screens/                  # Screen Objects and element interactions
├── scripts/                  # Demo app download and CI execution
├── .env.example              # Safe configuration reference
├── cucumber.yml              # Local and CI report profiles
├── Gemfile                   # Ruby dependencies
└── package.json              # Local Appium server and Android driver
```

## Requirements

- Ruby 4.0.6
- Node.js 24 LTS
- Java Development Kit 17 or newer
- Android Studio or Android SDK command-line tools
- An Android emulator or connected device

Node.js is used to install and run the local Appium server and UiAutomator2 driver. The test framework and scenarios remain written in Ruby.

The following environment variables must be available:

- `JAVA_HOME`
- `ANDROID_HOME`
- Android `platform-tools`, `emulator`, and `cmdline-tools` directories in `PATH`

## Local setup

Install the Ruby and Node.js dependencies:

```bash
bundle install
npm ci
```

Create the local configuration file if it does not exist:

```bash
cp .env.example .env
```

On PowerShell:

```powershell
Copy-Item .env.example .env
```

Download and verify the demo application:

```bash
npm run setup:app
```

The committed template does not contain the APK. The setup command downloads the official Appium ApiDemos release and validates its checksum before saving it locally.

List the available Android Virtual Devices and start one of them:

```bash
emulator -list-avds
emulator -avd <avd-name>
```

Confirm that Android Debug Bridge can see the emulator or connected device:

```bash
adb devices
```

## Run the tests

1. Start an Android emulator or connect a device.
2. Update `ANDROID_UDID` in `.env` if the device identifier is not `emulator-5554`.
3. Start Appium in one terminal:

```bash
npm run appium:start
```

4. Run the scenarios in another terminal:

```bash
bundle exec cucumber
```

Run one feature or scenario:

```bash
bundle exec cucumber features/controls.feature
bundle exec cucumber features/controls.feature:6
```

## Quality checks

Run Ruby linting and validate all Cucumber steps without opening a mobile session:

```bash
npm run check
```

Useful additional commands:

```bash
npm run lint
npm run test:dry
npm run appium:doctor
npm run appium:drivers
```

## Reports and failure evidence

Each normal run generates:

- `reports/cucumber-report.html`
- `reports/cucumber-messages.ndjson`

The CI profile generates HTML and JUnit reports. When a scenario fails, the hook also saves and attaches a screenshot and the current Android page source under `reports/failure-artifacts`.

The latest report from the default branch is available at [lucas-porto1.github.io/appium-mobile-ruby](https://lucas-porto1.github.io/appium-mobile-ruby/), so it can be opened directly without downloading an artifact. GitHub Actions artifacts are retained only after failures, when raw logs and diagnostics are useful.

Failure evidence uses unique filenames so scenarios with the same name and retried executions do not overwrite each other. If evidence capture fails, the original scenario failure is preserved.

Generated reports, APKs, local environment values, and installed dependencies are intentionally ignored by Git.

## Configuration

The default values live in `.env.example`. Use `.env` for local changes without modifying committed code:

```dotenv
APPIUM_SERVER_URL=http://127.0.0.1:4723
ANDROID_DEVICE_NAME=Android Emulator
ANDROID_UDID=emulator-5554
APP_PATH=apps/ApiDemos-debug.apk
ANDROID_APP_PACKAGE=io.appium.android.apis
ANDROID_APP_ACTIVITY=io.appium.android.apis.ApiDemos
ELEMENT_TIMEOUT_SECONDS=15
NEW_COMMAND_TIMEOUT_SECONDS=120
```

For a real project, replace the application path, package, and activity through `.env`. Adapt `driver/driver_factory.rb` only when the target platform requires additional capabilities.

## Why Cucumber is included

Cucumber is not required by Appium. It is used here intentionally to provide a portfolio-ready BDD example where product behavior remains readable outside the automation code. If a project does not benefit from business-readable specifications, the same Screen Objects and driver setup can be used with RSpec instead.

## CI behavior

GitHub Actions installs Java, Ruby, Node.js, Appium, the UiAutomator2 driver, and the demo APK. It then validates the code, starts an Android emulator, starts Appium, waits for the server to become ready, and runs the Cucumber suite. After pushes to `main`, it publishes the HTML report to GitHub Pages and places the direct URL in the deployment summary. Pull requests do not replace the published report; raw evidence is retained only when execution fails.

The mobile suite can run automatically on pushes and pull requests or manually through `Run workflow` in GitHub Actions. CI retries a failing scenario once and emits a GitHub warning when a scenario passes only after retry, keeping flaky behavior visible.

Reports can contain test data, screenshots, and technical details. Disable the Pages publishing job or use access-controlled reporting infrastructure before reusing this setup with sensitive client systems.

## Dependency maintenance

Dependabot checks Ruby gems, npm packages, and GitHub Actions every six months. Runtime files such as `.ruby-version` and `.nvmrc` are reviewed manually because Dependabot does not update them.
