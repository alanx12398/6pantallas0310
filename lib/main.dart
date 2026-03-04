import 'package:flutter/material.dart';
import 'package:myapp/paginas/cambiarcontra.dart';
import 'package:myapp/paginas/crear_ruleta.dart';
import 'package:myapp/paginas/inicio.dart';
import 'package:myapp/paginas/iniciosesion.dart';
import 'package:myapp/paginas/misruletas.dart';
import 'package:myapp/paginas/registrarse.dart';

// Definición de la lista global de ruletas
List<Map<String, dynamic>> listaGlobalRuletas = [];

void main() {
  runApp(const RuletaApp());
}

class RuletaApp extends StatelessWidget {
  const RuletaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ruleta App - Alan Pacheco 6J',
      // Configuración de Rutas Nombradas
      initialRoute: '/iniciosesion',
      routes: {
        '/inicio': (context) => const PantallaInicio(),
        '/mis_ruletas': (context) => const PantallaMisRuletas(),
        '/crear_ruleta': (context) => const PantallaCrearRuleta(),
        '/iniciosesion': (context) => LoginScreen(),
        '/registrarse': (context) => RegisterScreen(),
        '/cambiarcontra': (context) => ChangePasswordScreen(),

      },
    );
  }
}
