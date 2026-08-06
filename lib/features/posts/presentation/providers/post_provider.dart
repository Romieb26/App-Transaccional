import 'package:flutter/material.dart';

import '../../domain/entities/post_entity.dart';
import '../../domain/usecases/get_posts_usecase.dart';
import '../../domain/usecases/create_post_usecase.dart';
import '../../domain/usecases/update_post_usecase.dart';
import '../../domain/usecases/delete_post_usecase.dart';
import '../../data/datasources/post_remote_datasource.dart';

class PostProvider extends ChangeNotifier {
  final GetPostsUsecase _getPostsUsecase;
  final CreatePostUsecase _createPostUsecase;
  final UpdatePostUsecase _updatePostUsecase;
  final DeletePostUsecase _deletePostUsecase;

  PostProvider({
    required GetPostsUsecase getPostsUsecase,
    required CreatePostUsecase createPostUsecase,
    required UpdatePostUsecase updatePostUsecase,
    required DeletePostUsecase deletePostUsecase,
  })  : _getPostsUsecase = getPostsUsecase,
        _createPostUsecase = createPostUsecase,
        _updatePostUsecase = updatePostUsecase,
        _deletePostUsecase = deletePostUsecase;

  bool isLoading = false;
  String? error;
  List<PostEntity> posts = [];

  /// GET real. Se llama una vez al entrar a la pantalla.
  Future<void> fetchPosts() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      posts = await _getPostsUsecase.call();
    } on PostApiException catch (e) {
      error = 'Error ${e.statusCode ?? ''}: ${e.message}';
    } catch (e) {
      error = 'No se pudo conectar con la API.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// POST real. JSONPlaceholder no persiste, así que insertamos en la
  /// lista LOCAL el objeto que el servidor devolvió (con su id nuevo),
  /// en vez de volver a pedir la lista completa con GET.
  Future<bool> createPost(PostEntity post) async {
    error = null;
    try {
      final created = await _createPostUsecase.call(post);
      posts = [created, ...posts];
      notifyListeners();
      return true;
    } catch (e) {
      error = 'No se pudo crear el post.';
      notifyListeners();
      return false;
    }
  }

  /// PUT real. Igual que en create: actualizamos el item local con la
  /// respuesta del servidor en vez de refrescar todo con GET.
  Future<bool> updatePost(int id, PostEntity post) async {
    error = null;
    try {
      final updated = await _updatePostUsecase.call(id, post);
      posts = posts.map((p) => p.id == id ? updated : p).toList();
      notifyListeners();
      return true;
    } catch (e) {
      error = 'No se pudo actualizar el post.';
      notifyListeners();
      return false;
    }
  }

  /// DELETE real, optimista con rollback si falla.
  Future<bool> deletePost(int id) async {
    final backup = List<PostEntity>.from(posts);
    posts = posts.where((p) => p.id != id).toList();
    notifyListeners();

    try {
      await _deletePostUsecase.call(id);
      return true;
    } catch (e) {
      posts = backup;
      error = 'No se pudo eliminar el post.';
      notifyListeners();
      return false;
    }
  }
}
