import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/post_model.dart';

/// Excepción específica para errores de este datasource, con el
/// status code para que capas superiores puedan reaccionar distinto
/// según el error (404 vs 500 vs sin conexión).
class PostApiException implements Exception {
  final String message;
  final int? statusCode;

  PostApiException(this.message, {this.statusCode});

  @override
  String toString() => 'PostApiException($statusCode): $message';
}

class PostRemoteDatasource {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  /// GET https://jsonplaceholder.typicode.com/posts?_limit=20
  Future<List<PostModel>> fetchPosts() async {
    final response = await http.get(Uri.parse('$_baseUrl?_limit=20'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => PostModel.fromJson(json)).toList();
    }

    throw PostApiException(
      'Error al obtener los posts',
      statusCode: response.statusCode,
    );
  }

  /// GET https://jsonplaceholder.typicode.com/posts/{id}
  Future<PostModel> fetchPostById(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/$id'));

    if (response.statusCode == 200) {
      return PostModel.fromJson(jsonDecode(response.body));
    }

    throw PostApiException(
      'Post no encontrado',
      statusCode: response.statusCode,
    );
  }

  /// POST https://jsonplaceholder.typicode.com/posts
  /// JSONPlaceholder simula la creación: responde 201 con un id nuevo
  /// (normalmente 101) pero NO persiste el registro en su backend.
  Future<PostModel> createPost(PostModel post) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(post.toJson()),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return PostModel.fromJson(jsonDecode(response.body));
    }

    throw PostApiException(
      'No se pudo crear el post',
      statusCode: response.statusCode,
    );
  }

  /// PUT https://jsonplaceholder.typicode.com/posts/{id}
  /// JSONPlaceholder responde 200 con el objeto actualizado (eco),
  /// pero tampoco persiste el cambio.
  Future<PostModel> updatePost(int id, PostModel post) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/$id'),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(post.toJson()),
    );

    if (response.statusCode == 200) {
      return PostModel.fromJson(jsonDecode(response.body));
    }

    throw PostApiException(
      'No se pudo actualizar el post',
      statusCode: response.statusCode,
    );
  }

  /// DELETE https://jsonplaceholder.typicode.com/posts/{id}
  Future<void> deletePost(int id) async {
    final response = await http.delete(Uri.parse('$_baseUrl/$id'));

    if (response.statusCode != 200) {
      throw PostApiException(
        'No se pudo eliminar el post',
        statusCode: response.statusCode,
      );
    }
  }
}
