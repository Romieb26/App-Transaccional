import '../entities/roommate_entity.dart';
import '../repositories/roommate_repository.dart';

class GetRoommatesUsecase {
  final RoommateRepository repository;

  GetRoommatesUsecase(this.repository);

  Future<List<RoommateEntity>> call() async {
    return await repository.getRoommates();
  }
}
