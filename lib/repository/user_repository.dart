import 'package:app5_isep/models/user_model.dart';

abstract class UserRepository {
  Future<List<UserModel>> fetchAllUsers();
  Future<UserModel> fetchUsers(int identifiant);
  Future<UserModel> updateUser(UserModel user);
   Future<UserModel> delete( int identifiant );

}
