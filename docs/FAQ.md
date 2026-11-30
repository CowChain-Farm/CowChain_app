# Frequently asked questions

## The settings check fails

- Use `http://127.0.0.1:8080` instead of `http://localhost:8080`; CanvasKit resolves hostnames
  differently in some browsers.
- Confirm `linera service` is running and the wallet is unlocked.
- If the browser and service are on different machines, use a reverse proxy with TLS.

## No chain IDs are listed

The wallet has no usable chain. Create or activate a chain with the Linera CLI, then restart the
service and check the address again.

## The app stays on "requesting Micro Cow app"

Application creation is a chain operation and can take around 40 seconds. If it never completes,
verify the root chain ID and application ID, then check the service logs.

## The market does not load

The application has not been created on the selected chain. Return to settings, confirm the IDs and
log in again.

## A cow disappeared

Cows are stored with a 24 hour lifetime. A cow that is not fed within that window expires.
