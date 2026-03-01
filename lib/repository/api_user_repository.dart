import 'dart:convert';

import 'package:app5_isep/dto/user_dto.dart';
import 'package:app5_isep/models/user_model.dart';
import 'package:app5_isep/repository/user_repository.dart';
import 'package:http/http.dart' as http;

class ApiUserRepository implements UserRepository {
  static const _baseUrl = 'http://jsonplaceholder.typicode.com';
  @override
  Future<UserModel> delete(int identifiant) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() async {
    List<UserModel> users = [];
    try {
      final reponse = await http.get(Uri.parse('$_baseUrl/users'));
      if (reponse.statusCode == 200) {
        print(reponse.body);
        // traitement  avec userDto , userModel

        //important !!!
        // recupere les resultat en Map
        final resultat = jsonDecode(reponse.body);
        // convertir le resultat en List Map
        List<Map<String, dynamic>> contenu = List<Map<String, dynamic>>.from(
          resultat,
        );
        // convertit contenu en List UserModel
        users = contenu.map((utilisateursEncours) {
          // convertir l'utilisateurs encours en DTM
          UserDto dto = UserDto.fromJson(utilisateursEncours);

          // convertit le DTO en Model
          UserModel user = UserModel(
            identifiant: dto.id,
            prenomNom: dto.name,
            nomUtilisateur: dto.username,
            email: dto.email,
          );
          // retourne user model dans la list
          return user;
        }).toList();
      } else {
        throw Exception("Erreur de chargement de l'utilisateur");
      }
    } catch (e) {
      print('Erreur de chargement');
      rethrow; // important !
    }
    return users;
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
