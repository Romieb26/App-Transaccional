import '../entities/roommate_entity.dart';
import '../repositories/roommate_repository.dart';

class CreateRoommateUsecase {
  final RoommateRepository repository;

  CreateRoommateUsecase(this.repository);

  Future<void> call(RoommateEntity roommate) async {
    await repository.createRoommate(roommate);
  }
}
