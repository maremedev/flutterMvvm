import 'package:app5_isep/models/user_model.dart';
import 'package:app5_isep/repository/user_repository.dart';

class FirestoreUserRepository implements UserRepository{
  @override
  Future<UserModel> delete(int identifiant) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() {
    // TODO: implement fetchAllUsers
    // recuperation des donnnées depuis firestore
    throw UnimplementedError();
  }

  @override
  Future<UserModel> fetchUsers(int identifiant) {
    // TODO: implement fetchUsers
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }

}