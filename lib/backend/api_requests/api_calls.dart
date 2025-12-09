import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Product Group Code

class ProductGroup {
  static String getBaseUrl() => 'https://api.escuelajs.co/api/v1';
  static Map<String, String> headers = {};
  static GetPostsCall getPostsCall = GetPostsCall();
}

class GetPostsCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = ProductGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Get Posts',
      apiUrl: '${baseUrl}/products',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Product Group Code

/// Start Joke API Group Code

class JokeAPIGroup {
  static String getBaseUrl() => 'https://v2.jokeapi.dev/joke';
  static Map<String, String> headers = {};
  static FetchJokeCall fetchJokeCall = FetchJokeCall();
}

class FetchJokeCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = JokeAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'fetch joke',
      apiUrl: '${baseUrl}/Any',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? setupMeow(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.setup''',
      ));
  String? deliveryMeow(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.delivery''',
      ));
}

/// End Joke API Group Code

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}
