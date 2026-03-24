abstract class IHttpClient {
  Future<K> get<K>(String url, {Map? params, Map? headers});
  Future<K> post<K>(String url, {dynamic body, Map? headers});
}
