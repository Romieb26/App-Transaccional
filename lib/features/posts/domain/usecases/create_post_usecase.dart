import '../entities/post_entity.dart';
import '../repositories/post_repository.dart';

class CreatePostUsecase {
  final PostRepository repository;
  CreatePostUsecase(this.repository);

  Future<PostEntity> call(PostEntity post) => repository.createPost(post);
}
