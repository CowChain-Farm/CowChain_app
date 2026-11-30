# Micro Cow — Flutter client

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
[![GraphQL](https://img.shields.io/badge/GraphQL-E10098?style=for-the-badge&logo=graphql&logoColor=white)](https://graphql.org)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

<div align="center">
  <img src="micro_cow.png" alt="Micro Cow" width="480">
  <p>A cross-platform client for the Linera Micro Cow idle game.</p>
</div>

## Overview

Micro Cow is an idle game built on Linera microchains. The game rules live in a Rust contract; this
repository contains the Flutter client that talks to the contract through a local Linera GraphQL
service. Web and Windows are the supported targets.

The client handles wallet configuration, chain selection, application creation and the game UI
(market, farm, cow cards and settings).

Other repositories in the [CowChain Farm organization](https://github.com/orgs/CowChain-Farm/repositories):

| Repository | Purpose |
| --- | --- |
| `CowChain_app` | This Flutter client |
| `cowchain-farm-soroban` | Stellar/Soroban contract |
| `CowChain_alert` | Event notification service |

## Prerequisites

- Flutter 3.22.2 and Dart 3.4.3 (see `environment` in [`pubspec.yaml`](pubspec.yaml)).
- A running Linera node with the GraphQL service enabled (`linera service`).
- A Linera wallet with a funded chain and the Micro Cow application ID.

```shell
flutter --version
flutter doctor
```

## Install, run and build

```shell
flutter pub get
```

Run on a local browser:

```shell
flutter run --web-renderer canvaskit -d web-server --web-port 45454
```

Build a release bundle into `build/web`:

```shell
flutter clean
flutter pub get
flutter build web --web-renderer canvaskit --release
```

## Configuration

Open the **Settings** page and provide:

| Setting | Description |
| --- | --- |
| GraphQL service address | Usually `http://127.0.0.1:8080` |
| Chain ID | The chain used to play |
| Root chain ID | The chain where the application was published |
| Application ID | Returned when the contract was deployed |

Use `127.0.0.1` rather than `localhost` where possible. Values are stored locally with
`shared_preferences`, so they only need to be entered once per browser profile.

## How to play

1. Start `linera service`.
2. On the login page, choose **Wallet Setting** and fill in the fields above.
3. Confirm, then log in. The app requests the Micro Cow application if the chain does not have it.
4. First-time players are initialized with 10,000 LINERA tokens.
5. Buy a cow from the market. Cow names are unique and gender is assigned by the contract.
6. Feed every six hours. An unfed cow dies after 24 hours.
7. After three days, a cow can be sold back to the market.

Initialization can take up to about 40 seconds while the application is created on chain.

## Feeding and pricing

| Hunger | Time since last feed | Effect if fed now |
| --- | --- | --- |
| Full | 0–6 hours | No change |
| Hungry | 6–12 hours | +0.5% |
| Peckish | 12–18 hours | +0.25% |
| Famished | 18–24 hours | −1% |

Cows cannot be sold before they are three days old. The contract returns an appraisal before the
sale is confirmed.

## Project structure

```text
assets/graphql/     Query and mutation documents loaded at runtime
lib/core/           Colors, constants, network client and providers
lib/helpers/        Dialog and utility helpers
lib/pages/          Routing targets (login, farm, market, settings, credits)
lib/widgets/        Reusable UI components
web/, windows/,
linux/, android/    Platform runners
```

See [ARCHITECTURE.md](docs/ARCHITECTURE.md) for details and [DEPLOYMENT.md](docs/DEPLOYMENT.md) for
serving a release build.

## Troubleshooting

For settings check failures, missing chains or slow application creation, see [docs/FAQ.md](docs/FAQ.md).

## Development

See [CONTRIBUTING.md](CONTRIBUTING.md). Releases are listed in [CHANGELOG.md](CHANGELOG.md).

## License

Distributed under the [MIT License](LICENSE).
