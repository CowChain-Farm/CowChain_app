# Contributing

Thanks for helping improve the Micro Cow client.

## Workflow

1. Branch from `master` and keep changes focused.
2. Run the checks below before opening a pull request.
3. Update `CHANGELOG.md` for user-visible changes.
4. If a GraphQL document changes, update its Dart model in the same pull request.

## Local checks

```shell
flutter pub get
flutter analyze
flutter test
flutter build web --web-renderer canvaskit --release
```

## Conventions

- Keep UI code under `lib/pages` and `lib/widgets`; shared state belongs in `lib/core/providers`.
- Add GraphQL documents to `assets/graphql/` and register their paths in
  `lib/core/network/graphql_const.dart`.
- Do not hard-code chain IDs, application IDs or endpoint URLs in widgets. They are user settings.
- Prefer `const` constructors where the widget tree allows it.

## Reporting issues

Include the Flutter version, target platform, Linera service version, app version and the steps to
reproduce. Remove wallet addresses from logs before sharing them.
