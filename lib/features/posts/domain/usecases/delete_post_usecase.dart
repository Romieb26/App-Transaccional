import '../repositories/post_repository.dart';

class DeletePostUsecase {
  final PostRepository repository;
  DeletePostUsecase(this.repository);

  Future<void> call(int id) => repository.deletePost(id);
}
