import '../repositories/roommate_repository.dart';

class DeleteRoommateUsecase {
  final RoommateRepository repository;

  DeleteRoommateUsecase(this.repository);

  Future<void> call(String id) async {
    await repository.deleteRoommate(id);
  }
}
