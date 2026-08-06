import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_remote_datasource.dart';
import '../models/post_model.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDatasource datasource;

  PostRepositoryImpl(this.datasource);

  @override
  Future<List<PostEntity>> getPosts() => datasource.fetchPosts();

  @override
  Future<PostEntity> getPostById(int id) => datasource.fetchPostById(id);

  @override
  Future<PostEntity> createPost(PostEntity post) {
    return datasource.createPost(PostModel.fromEntity(post));
  }

  @override
  Future<PostEntity> updatePost(int id, PostEntity post) {
    return datasource.updatePost(id, PostModel.fromEntity(post));
  }

  @override
  Future<void> deletePost(int id) => datasource.deletePost(id);
}
