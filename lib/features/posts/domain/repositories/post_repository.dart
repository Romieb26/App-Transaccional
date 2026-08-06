import '../entities/post_entity.dart';

/// Contrato que define las operaciones CRUD del recurso Post.
/// La capa de presentación depende de esta interfaz, nunca de la
/// implementación concreta (inversión de dependencias).
abstract class PostRepository {
  Future<List<PostEntity>> getPosts();
  Future<PostEntity> getPostById(int id);
  Future<PostEntity> createPost(PostEntity post);
  Future<PostEntity> updatePost(int id, PostEntity post);
  Future<void> deletePost(int id);
}
