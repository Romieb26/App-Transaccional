import '../entities/post_entity.dart';
import '../repositories/post_repository.dart';

class UpdatePostUsecase {
  final PostRepository repository;
  UpdatePostUsecase(this.repository);

  Future<PostEntity> call(int id, PostEntity post) => repository.updatePost(id, post);
}
