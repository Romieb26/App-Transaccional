import 'package:flutter/material.dart';

import '../../domain/entities/roommate_entity.dart';
import '../../domain/usecases/get_roommates_usecase.dart';
import '../../domain/usecases/create_roommate_usecase.dart';
import '../../domain/usecases/delete_roommate_usecase.dart';

class RoommateProvider extends ChangeNotifier {
  final GetRoommatesUsecase _getRoommatesUsecase;
  final CreateRoommateUsecase _createRoommateUsecase;
  final DeleteRoommateUsecase _deleteRoommateUsecase;

  RoommateProvider({
    required GetRoommatesUsecase getRoommatesUsecase,
    required CreateRoommateUsecase createRoommateUsecase,
    required DeleteRoommateUsecase deleteRoommateUsecase,
  })  : _getRoommatesUsecase = getRoommatesUsecase,
        _createRoommateUsecase = createRoommateUsecase,
        _deleteRoommateUsecase = deleteRoommateUsecase;

  bool isLoading = false;
  String? error;
  List<RoommateEntity> roommates = [];

  /// Carga los roomies desde la API (GET real).
  Future<void> fetchRoommates() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      roommates = await _getRoommatesUsecase.call();
    } catch (e) {
      error = 'No se pudieron cargar los roomies.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Crea un roomie en la API (POST real) y refresca la lista.
  Future<bool> addRoommate(RoommateEntity roommate) async {
    error = null;
    notifyListeners();

    try {
      await _createRoommateUsecase.call(roommate);
      await fetchRoommates();
      return true;
    } catch (e) {
      error = 'No se pudo agregar al roomie.';
      notifyListeners();
      return false;
    }
  }

  /// Elimina un roomie en la API (DELETE real), optimista con rollback.
  Future<bool> deleteRoommate(String id) async {
    final backup = List<RoommateEntity>.from(roommates);
    roommates = roommates.where((r) => r.id != id).toList();
    notifyListeners();

    try {
      await _deleteRoommateUsecase.call(id);
      return true;
    } catch (e) {
      roommates = backup;
      error = 'No se pudo eliminar al roomie.';
      notifyListeners();
      return false;
    }
  }
}
