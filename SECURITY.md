# Security Policy

## Reporting a vulnerability

Use the **Security** tab of this repository to open a private advisory. Do not open a public issue
for a vulnerability. Include the affected screen or network call and steps to reproduce.

## User data

This app stores the Linera GraphQL address, chain IDs and application ID in local browser or device
preferences. It never stores a private key.

- Do not log wallet contents, transaction payloads or full configuration dumps.
- Do not pre-fill example endpoints that point to a third-party server.
- Any secret-looking value in documentation is a placeholder.
