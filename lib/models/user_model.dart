class UserModel {
  final int _identifiant;
  String _prenomNom;
  String _nomUtilisateur;
  String _email;
  UserModel({
    required int identifiant,
    required String prenomNom,
    required String nomUtilisateur,
    required String email,
  }) : _identifiant = identifiant,
       _prenomNom = prenomNom,
       _nomUtilisateur = nomUtilisateur,
       _email = email {
    // regles metier
    _validationIdentifiant(_identifiant);
    _validationPrenomNom(_prenomNom);
    _validationNomUtilisateur(_nomUtilisateur);
    _validationEmail(_email);
  }
  //regles metier privés
  _validationIdentifiant(int identifiant) {
    if (identifiant < 0) {
      throw Exception("identifiant ne peut pas etre inferieur é zéro");
    }
  }

  _validationPrenomNom(String prenomNom) {
    if (prenomNom.trim().isEmpty) {
      throw Exception("le prenom et le nom ne doivent pas etre vide");
    }
  }

  _validationNomUtilisateur(String nomUtilisateur) {
    if (nomUtilisateur.trim().contains(' ')) {
      throw Exception("le  nom d'utilisateur ne peut pas contenir de l'espace");
    }
  }

  _validationEmail(String email) {
    if (!email.trim().contains('@')) {
      throw Exception("l'email contient l'@");
    }
  }

  //  les getters
  int get identifiant => _identifiant;
  String get prenomNom => _prenomNom;
  String get nomUtilisateur => _nomUtilisateur;
  String get email => _email;

  // les methodes metiers
  void chargerPrenomNom(String nouveauNomUtilisateur) {
    _validationNomUtilisateur(nouveauNomUtilisateur);
    _nomUtilisateur = nouveauNomUtilisateur;
  }

  void chargerEmail(String nouveauEmail) {
    _validationEmail(nouveauEmail);
    _email = nouveauEmail;
  }
}
