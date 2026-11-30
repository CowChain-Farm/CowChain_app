# GraphQL documents

This directory contains the queries and mutations sent to the Linera GraphQL service.

- Files in the root are queries.
- Files in `mutation/` are mutations.
- Each file contains exactly one operation.
- Operation names match the Dart model file names in `lib/core/network/graphql_model/`.

Add new documents here, register their asset path in `lib/core/network/graphql_const.dart`, and add
a matching typed model. Documents are loaded at runtime through `GraphQLAssetBundle`, so adding or
editing one does not require regenerating code.
