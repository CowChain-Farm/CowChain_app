# Deployment

## Web release

```shell
flutter clean
flutter pub get
flutter build web --web-renderer canvaskit --release
```

The output is in `build/web/`. Serve it from any static host. Because the app uses CanvasKit, the
host should send the WASM MIME type (`application/wasm`) for `.wasm` files and enable gzip or
brotli compression.

A local preview can be served with Python:

```shell
cd build/web
python3 -m http.server 8080
```

Open `http://127.0.0.1:8080` and configure the Linera GraphQL address on the settings page.

## Linera service

The client does not embed a node. Run `linera service` on the machine that owns the wallet and make
sure the GraphQL port is reachable from the browser. For local development, keep the service bound
to loopback and use `http://127.0.0.1:8080` in the app.

If the browser and the service are on different machines, put the service behind a TLS-terminating
reverse proxy. Do not expose an unauthenticated GraphQL port to the public internet.

## Desktop and Android

```shell
flutter build windows --release
flutter build linux --release
flutter build apk --release
```

Platform runners are checked in under `windows/`, `linux/` and `android/`. Update their app IDs and
signing configuration before publishing.
