import 'package:app5_isep/app_state.dart';
import 'package:app5_isep/repository/api_user_repository.dart';
import 'package:app5_isep/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  late UserViewModel _uvm;

  @override
  void initState() {
    print(' initState appelé');
    super.initState();

    try {
      print('Création du ViewModel');
      _uvm = UserViewModel(ApiUserRepository());
      print(' ViewModel créé avec succès');
      _recupereUsers();
    } catch (e) {
      print(' ERREUR dans initState: $e');
    }
  }

  Future<void> _recupereUsers() async {
    print(' Appel de _recupereUsers()');
    setState(() {
      print(' Premier setState (avant chargement)');
    });
    await _uvm.chargementUtilisateurs();
    setState(() {
      print(' Deuxième setState (après chargement)');
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              print("Passe en mode clair");
              AppState().themeChoisi =
                  ThemeMode.light; // modification de la variables
              AppState().update(() {}); // rebuilder toutes les pages
            },
            icon: Icon(Icons.light_mode),
          ),
          IconButton(
            onPressed: () {
              print("passer en mode sombre");
              AppState().themeChoisi = ThemeMode.dark;
              AppState().update(() {});
            },
            icon: Icon(Icons.dark_mode),
          ),
        ],
        title: const Text("Accueil"),
      ),
      body: Center(child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    // on affiche le chargeur
    if (_uvm.isLoading) {
      return CircularProgressIndicator();
    }
    // si l'erreur
    if (_uvm.erreur != null) {
      return Text(
        "Une erreur est survenu:${_uvm.erreur} ",
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      );
    }
    // si liste est vide
    if (_uvm.utilisateurs.isEmpty) {
      return Text("Aucun utilisateur trouvé");
    }
    // Paas besoin d'un if , car la variable utilisateur contient les utilisateurs
    // Donc on retourne le ListView
    return ListView.separated(
      itemBuilder: (context, index) {
        // recuperation de l'utilisateur
        final user = _uvm.utilisateurs[index];
        return ListTile(
          title: Text(user.prenomNom),
          subtitle: Text(user.email),
          leading: CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(
              "http://i.pravatar.cc/160?u=${user.identifiant}",
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => Divider(height: 3),
      itemCount: _uvm.utilisateurs.length,
    );
  }
}
