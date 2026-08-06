import '../entities/post_entity.dart';
import '../repositories/post_repository.dart';

class GetPostsUsecase {
  final PostRepository repository;
  GetPostsUsecase(this.repository);

  Future<List<PostEntity>> call() => repository.getPosts();
}
