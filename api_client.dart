// lib/core/network/api_client.dart
import 'dart:convert';

import 'package:http/http.dart' as http;

/// Exceção padronizada para erros de rede/HTTP.
class ApiException implements Exception {
  ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'ApiException($statusCode): $message';
}

/// Cliente HTTP base do app — **Design Pattern: Singleton**.
///
/// Garante uma única instância (mesma baseUrl, headers e token) em todo o app.
///
/// Uso:
/// ```dart
/// ApiClient.instance.configure(baseUrl: 'https://api.campusnav.edu/v1');
/// final json = await ApiClient.instance.get('/locations');
/// ```
class ApiClient {
  // Construtor privado: impede `ApiClient()` fora desta classe.
  ApiClient._internal();

  // Instância única, criada uma vez (eager).
  static final ApiClient _instance = ApiClient._internal();

  /// Ponto de acesso global à instância única.
  static ApiClient get instance => _instance;

  /// Factory que também devolve a mesma instância (`ApiClient()` funciona).
  factory ApiClient() => _instance;

  http.Client _httpClient = http.Client();
  String _baseUrl = 'https://api.campusnav.edu/v1';
  String? _authToken;
  Duration _timeout = const Duration(seconds: 15);

  /// Configura o cliente (baseUrl, timeout e, para testes, um client fake).
  void configure({
    String? baseUrl,
    Duration? timeout,
    http.Client? httpClient,
  }) {
    if (baseUrl != null) _baseUrl = baseUrl;
    if (timeout != null) _timeout = timeout;
    if (httpClient != null) _httpClient = httpClient;
  }

  /// Define (ou remove, com null) o token Bearer enviado nas requisições.
  void setAuthToken(String? token) => _authToken = token;

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        if (_authToken != null) 'Authorization': 'Bearer $_authToken',
      };

  Uri _uri(String path, [Map<String, String>? query]) =>
      Uri.parse('$_baseUrl$path').replace(queryParameters: query);

  /// GET — retorna o JSON decodificado (Map ou List).
  Future<dynamic> get(String path, {Map<String, String>? query}) =>
      _send(() => _httpClient.get(_uri(path, query), headers: _headers));

  /// POST com corpo JSON.
  Future<dynamic> post(String path, {Object? body}) => _send(() =>
      _httpClient.post(_uri(path), headers: _headers, body: jsonEncode(body)));

  /// PUT com corpo JSON.
  Future<dynamic> put(String path, {Object? body}) => _send(() =>
      _httpClient.put(_uri(path), headers: _headers, body: jsonEncode(body)));

  /// DELETE.
  Future<dynamic> delete(String path) =>
      _send(() => _httpClient.delete(_uri(path), headers: _headers));

  /// Executa a requisição, aplica timeout e converte erros em [ApiException].
  Future<dynamic> _send(Future<http.Response> Function() request) async {
    try {
      final response = await request().timeout(_timeout);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        if (response.body.isEmpty) return null;
        return jsonDecode(utf8.decode(response.bodyBytes));
      }
      throw ApiException('Erro HTTP ${response.statusCode}',
          statusCode: response.statusCode);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Falha de rede: $e');
    }
  }
}
