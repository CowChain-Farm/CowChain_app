# Architecture

## Runtime model

The client is a Flutter application with four supported targets in the repository: web, Windows,
Linux and Android. Runtime state is provided through `provider`, and navigation uses `go_router`.

`DApps` in `lib/main.dart` registers `CowProvider` only on web and Windows. Other platforms keep
the placeholder provider list and therefore use the read-only UI path.

## Layers

| Layer | Location | Responsibility |
| --- | --- | --- |
| Pages | `lib/pages/` | Route targets and screen-level state |
| Widgets | `lib/widgets/` | Reusable cow cards, buttons and dialogs |
| Providers | `lib/core/providers/` | Shared application state |
| Network | `lib/core/network/` | GraphQL service, asset loader and response parsing |
| Models | `lib/core/network/graphql_model/` | Typed representations of GraphQL results |
| Helpers | `lib/helpers/` | Formatting, dialogs and platform stubs |

## GraphQL documents

Queries and mutations are stored as `.graphql` files under `assets/graphql/`. They are loaded at
runtime by `GraphQLAssetBundle` and registered through constants in
`lib/core/network/graphql_const.dart`. Keeping documents in assets means a query can be changed
without recompiling Dart code.

`LineraResponseParser` normalizes the `{ data, errors }` shape returned by the Linera service into
the typed models.

## Configuration

The settings page stores the GraphQL endpoint, chain ID, root chain ID and application ID with
`shared_preferences`. `CowProvider` reads them on startup; no configuration is compiled into the
binary.

## Routing

Routes are declared in `DApps._router`. Unauthenticated visitors are redirected to `/login`, except
for `/` and `/setting`. Authenticated visitors are redirected away from `/login` to `/farm`.
