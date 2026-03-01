// sans utilisation de provider
import 'package:app5_isep/models/user_model.dart';
import 'package:app5_isep/repository/user_repository.dart';

class UserViewModel {
  final UserRepository repository; //polymorphisme
  UserViewModel(this.repository);
  // declaration des variables d'etat
  List<UserModel> utilisateurs = [];
  String? erreur;
  bool isLoading = false;
  Future<void> chargementUtilisateurs() async {
    erreur = null;
    isLoading = true;
    try {
      utilisateurs = await repository.fetchAllUsers();
    } catch (e) {
      erreur = e.toString();
      isLoading = false;
    } finally {
      isLoading = false;
    }
  }
}
