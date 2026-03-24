import 'dart:convert';
import 'package:http/http.dart';

import 'ihttp_client.dart';

class HttpClient implements IHttpClient {
  HttpClient(this._client);

  final Client _client;

  @override
  Future<K> get<K>(
    String url, {
    Map? params,
    Map? headers,
  }) async {
    final uri = Uri.parse(url).replace(queryParameters: params?.cast());

    final response = await _client.get(uri, headers: headers?.cast());

    final data = jsonDecode(response.body);

    return data as K;
  }

  @override
  Future<K> post<K>(
    String url, {
    dynamic body,
    Map? headers,
  }) async {
    final uri = Uri.parse(url);

    final response = await _client.post(
      uri,
      headers: _normalizeHeaders(headers),
      body: body,
    );

    final data = jsonDecode(response.body);

    return data as K;
  }

  Map<String, String> _normalizeHeaders(Map? headers) {
    return {
      'Content-Type': 'application/json',
      if (headers != null)
        ...headers.map(
          (key, value) => MapEntry(key.toString(), value.toString()),
        ),
    };
  }
}
