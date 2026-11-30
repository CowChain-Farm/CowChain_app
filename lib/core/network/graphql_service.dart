import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:micro_cow_app/main.dart';
import 'linera_response_parser.dart';

const String errNode = 'Local node operation failed';
const String errRegister = 'not registered by the chain during Query';

String normalizeGraphQLError(String message) {
  if (message.contains(errNode) && message.contains(errRegister)) return 'app not registered';
  if (message.contains('HandshakeException') || message.contains('Failed host lookup')) {
    return 'unable to connect';
  }
  if (message.contains('FormatException')) return 'invalid address';
  if (message.contains('ServerException')) {
    return 'unable to connect, make sure you entered correct address, and allow Insecure Content '
        'on your browser setting if the address is served with HTTP protocol';
  }
  if (message.contains('TimeoutException')) return 'connection timeout';
  return message;
}

class GraphQLService {
  GraphQLService._();

  static GraphQLClient createGraphQlClient(String baseUrl) {
    HttpLink httpLink = HttpLink(baseUrl, parser: const LineraResponseParser());
    return GraphQLClient(link: httpLink, cache: GraphQLCache());
  }

  static Future<(QueryResult?, String?)> performQuery(
    GraphQLClient client,
    String query, {
    Map<String, dynamic>? variables = const {},
  }) async {
    try {
      QueryOptions options = QueryOptions(
        document: gql(query),
        variables: variables ?? const {},
        fetchPolicy: FetchPolicy.noCache,
      );

      QueryResult result = await client.query(options).timeout(graphQLConnectionTimeout);

      if (result.hasException) {
        return (null, normalizeGraphQLError(_errorHandling(result.exception!)));
      }

      if (result.data == null) {
        return (null, "Data Not Found or Null");
      }

      return (result, null);
    } catch (e) {
      return (null, normalizeGraphQLError(e.toString()));
    }
  }

  static Future<(QueryResult?, String?)> performMutation(
    GraphQLClient client,
    String query, {
    Map<String, dynamic>? variables = const {},
  }) async {
    try {
      MutationOptions options = MutationOptions(
        document: gql(query),
        variables: variables ?? const {},
        fetchPolicy: FetchPolicy.noCache,
      );

      QueryResult result = await client.mutate(options).timeout(graphQLConnectionTimeout);

      if (result.hasException) {
        return (null, normalizeGraphQLError(_errorHandling(result.exception!)));
      }

      if (result.data == null) {
        return (null, "Data Not Found or Null");
      }

      return (result, null);
    } catch (e) {
      return (null, normalizeGraphQLError(e.toString()));
    }
  }

  static String _errorHandling(OperationException exception) {
    String errorMessage;
    if (exception.graphqlErrors.isNotEmpty) {
      GraphQLError error = exception.graphqlErrors.first;
      errorMessage = error.message;
    } else if (exception.linkException != null) {
      var clientException = exception.linkException;
      if (clientException is UnknownException) return "Something went wrong";
      errorMessage = clientException.toString();
    } else {
      errorMessage = 'Something went wrong';
    }
    return errorMessage;
  }
}
