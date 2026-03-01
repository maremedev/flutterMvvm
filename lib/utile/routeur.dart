import 'package:app5_isep/views/page_accueil.dart';
import 'package:app5_isep/views/page_compteur.dart';
import 'package:app5_isep/views/page_profil.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const  String routeInitial = '/page-accueil';
  static final Map<String, WidgetBuilder> routes = {
    routeInitial: (context) => PageAccueil(),
    '/page-profil': (context) => PageProfil(),
    '/page-compteur':(context) => PageCompteur(),
   
  };
}